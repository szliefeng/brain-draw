import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/switch_mode_interface.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/main_line_show_helper.dart';
import 'package:bestBrain/utils/image_cache_utils.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/feedback_util.dart';

class NormalDrawImpl extends BaseDrawGame implements SwitchModeInterface {
late   LockModeModel lockModeModel;

late   PetRewardedLevelModel petRewardedLevelModel;

late   GameTimingModeModel gameTimingModeModel;

  Timer? timer;

  @override
  void initContext(BuildContext context) {
    super.initContext(context);
    this.lockModeModel = Provider.of<LockModeModel>(context, listen: false);
    this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
    this.gameTimingModeModel = Provider.of<GameTimingModeModel>(context, listen: false);
  }

  setGameModel(GameModel model) {
    super.setGameModel(model);
    this.gameTimingModeModel.setGameModel(model);
  }

  @override
  Future loadGameResources() async {
    clearMemoryImageCache();

    if (model.multiModeHelper.isMultiMode) {
      baseBean = model.multiModeHelper.baseBean;
    } else {
      baseBean = RandomLevelList.getInstance().getGameBean(level);
    }

    model.switchModel.reset();

    var sp = await SpUtil.instance;
    var custom = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    if (level == custom) {
      hintCount = await GameHelper.getLightBulbCount();
    } else {
      hintCount = hintCountConfig;
    }
    isNewLevel = level >= custom;
    umentTag = gameProfile.umentTag;

    gameTimingModeModel.resetTimingLevelTitle(context, level, isNewLevel);
    gameLevelTitleModel.resetHideLevelTitle();
    super.loadGameResources();
    MainLineShowHelper.startMainLineShow(model, timer);
    BuriedPointUtils.instance.gtStartPlay(gameMode, isContinue, level);
    analyticsEvent(name: 'level_start', map: {'level_name': umentTag});

    // 开始游戏的时候解锁画板
    paintBoardModel.lock = false;
  }

  @override
  void answerCorrect() async {
    if (model.multiModeHelper.addSchedule(this)) return;

    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;
    FeedbackUtil.pass();

    clearPaintBoard();
    gameLevelTitleModel.clearLevelTitle();
    gameLevelTitleModel.loadEndTitle();
    model.refresh();

    MainLineShowHelper.showRating(level);
    MainLineShowHelper.showLikeTip(level, gameLikeModel);
    MainLineShowHelper.showPetLeavingTip(level, model);

    await endGame();
  }

  @override
  void skipSuccess() async {
    if (model.multiModeHelper.addSchedule(this)) return;
    model.multiModeHelper.initData(false);

    //打点
    umengEvent(name: "game_skip_success", label: "${level + 1}_${umentTag}_${3 - hintCount}");
    await endGame();
    nextLevel();
  }

  @override
  Future endGame() async {
    super.endGame();
    // 先保存过关进度，再展示过关通知。通知展示（宠物升级/解锁弹窗等）不应影响进度的落盘，
    // 否则一旦通知逻辑抛异常，saveCustomsPass 被跳过，后续关卡会因"当前关号 != 已保存数"连锁保存失败。
    await GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: level);
    await MainLineShowHelper.showNotification(petModel, lockModeModel, model);
    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'success'});
    RandomLevelList.getInstance().addRecord(true, isNewLevel);
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    model.multiModeHelper.initData(false);
    await showInterstitial(context, '下一个关卡');

    level++;

    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }

    bool isShow = false;
    /// 63 以后才弹宠物挑战关卡
    if(level > minPetRewardedLevel){
       isShow = await petRewardedLevelModel.showRewardedDialog(context, type: PetRewardedPopType.passLevel, replace: true);
    }

    if (!isShow) {
      final baseBean = RandomLevelList.getInstance().getGameBean(level);
      switchMode(baseBean);
    }
  }

  @override
  void restartGame() async {
    super.restartGame();
    await RandomLevelList.getInstance().addRecord(false, true, level: level);
    final baseBean = RandomLevelList.getInstance().getGameBean(level);
    switchMode(baseBean);
  }

  @override
  void saveHintRecord(int hintRecord) {
    GameHelper.saveLightBulbCount(hintRecord, customsPass: level);
  }

  @override
  void switchMode(BaseGameBean bean) {
    debugPrint('switchMode');
    var baseGame = bean;
    if (baseGame is GameMultiModeBean) {
      model.multiModeHelper.initData(true, bean: baseGame as GameMultiModeBean);
      baseGame = (baseGame as GameMultiModeBean).list[0];
    }
    if (baseGame is EraseBean) {
      clearPaintBoard();
      model.switchBaseGame(eraseMode, level);
      model.switchModel.initSwitchAnim(SwitchSceneStatus.drawToErase);
    } else if (baseGame is GameProfileBean) {
      hintCount = hintCountConfig;
      gameStatus = GameStatus.normal;
      clearPaintBoard();
      paintBoardModel.lock = false;
      model.refresh();
      loadGameResources();
    }
  }

  @override
  bool get isAllPassCustoms => level > gameNormalList.length - 1;

  @override
  int get gameMode => normalMode;
}
