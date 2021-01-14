import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/main_line_show_helper.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class NormalDrawImpl extends BaseDrawGame {
  PetModel petModel;

  LockModeModel lockModeModel;

  PetRewardedLevelModel petRewardedLevelModel;

  GameTimingModeModel gameTimingModeModel;

  Timer timer;

  @override
  void initContext(BuildContext context) {
    super.initContext(context);
    this.petModel = Provider.of<PetModel>(context, listen: false);
    this.lockModeModel = Provider.of<LockModeModel>(context, listen: false);
    this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
    this.gameTimingModeModel = Provider.of<GameTimingModeModel>(context, listen: false);
  }

  setGameModel(GameModel model) {
    super.setGameModel(model);
    this.gameTimingModeModel.setGameModel(model);
  }

  @override
  void loadGameResources() async {
    baseBean = RandomLevelList.getInstance().getGameBean(level);
    if (baseBean is EraseBean) {
      model.switchBaseGame(eraseMode, level);
      model.switchModel.initSwitchAnim(SwitchSceneStatus.drawToErase);
      return;
    } else {
      model.switchModel.reset();
    }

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
  }

  @override
  void answerCorrect() async {
    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;

    clearPaintBoard();
    gameLevelTitleModel.clearLevelTitle();
    model.refresh();

    MainLineShowHelper.showRating(level);
    MainLineShowHelper.showLikeTip(level, gameLikeModel);

    await endGame();
  }

  @override
  void skipSuccess() async {
    //打点
    umengEvent(name: "game_skip_success", label: "${level + 1}_${umentTag}_${3 - hintCount}");
    await endGame();
    nextLevel();
  }

  @override
  Future endGame() async {
    super.endGame();
    await MainLineShowHelper.showNotification(petModel, lockModeModel, model);
    await GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: level);
    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'success'});
    RandomLevelList.getInstance().addRecord(true, isNewLevel);
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    await showInterstitial(context, '下一个关卡');

    level++;

    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }

    var isShow = await petRewardedLevelModel.showRewardedDialog(context, type: PetRewardedPopType.passLevel, replace: true);

    if (!isShow) {
      //恢复默认配置，并且加载下一关的数据
      hintCount = hintCountConfig;
      gameStatus = GameStatus.normal;
      clearPaintBoard();
      paintBoardModel.lock = false;
      loadGameResources();
      model.refresh();
    }
  }

  @override
  void restartGame() async {
    super.restartGame();
    await RandomLevelList.getInstance().addRecord(false, true, level: level);
    baseBean = RandomLevelList.getInstance().getGameBean(level);
    umentTag = gameProfile.umentTag;
    debugPrint('umentTag --> $umentTag');
    paintBoardModel.clear();

    loadGameResources();
  }

  @override
  void saveHintRecord(int hintRecord) {
    GameHelper.saveLightBulbCount(hintRecord, customsPass: level);
  }

  @override
  bool get isAllPassCustoms => level >= gameNormalList.length - 1;

  @override
  int get gameMode => normalMode;
}
