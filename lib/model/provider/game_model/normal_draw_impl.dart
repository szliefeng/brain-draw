import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supercharged/supercharged.dart';

class NormalDrawImpl extends BaseDrawGame {
  PetModel petModel;

  LockModeModel lockModeModel;

  PetRewardedLevelModel petRewardedLevelModel;

  GameTimingModeModel gameTimingModeModel;

  Timer timer;

  bool isShowTutorial = false;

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
    debugPrint('level --> $level');
    baseBean = gameNormalList[level];

    if (baseBean is EraseBean) {
      model.switchBaseGame(eraseMode, level);
      return;
    }

    gameTimingModeModel.resetTimingLevelTitle(context, level, isNewLevel);
    gameLevelTitleModel.resetHideLevelTitle();

    var sp = await SpUtil.instance;
    var custom = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    if (level == custom) {
      hintCount = await GameHelper.getLightBulbCount();
    } else {
      hintCount = hintCountConfig;
    }

    isNewLevel = level >= custom;

    umentTag = gameProfile.umentTag;

    super.loadGameResources();

    ///打点开启第一关
    LevelShowDialogHelper.level1TrackEvent(level);
    LevelShowDialogHelper.level5TrackEvent(level);
    //第一关
    LevelShowDialogHelper.firstShowTutorialDialog(context, level, timer);
    //显示提示引导教程，第二关
    LevelShowDialogHelper.showTipTutorial(model, timer);
    //奖励关卡送道具
    LevelShowDialogHelper.showRewardLevelListDialog(context, level, remoteConfigModel.rewardLevelList);
    LevelShowDialogHelper.showDefaultRewardDialog(context, model);
    Future.delayed(400.milliseconds, () {
      //配置特定关卡弹出的奖励label
      if (hintCount == hintCountConfig) {
        remoteConfigModel.configLevel(context, level + 1);
      }
      LevelShowDialogHelper.showAnswerAreaDialog(context, model);
    });

    BuriedPointUtils.instance.gtStartPlay(gameMode, isContinue, level);
    analyticsEvent(name: 'level_start', map: {'level_name': umentTag});
  }

  @override
  void answerCorrect() async {
    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;

    clearPaintBoard();
    gameDrawAnswerModel.clearTitleExplain();
    model.refresh();

    LevelShowDialogHelper.level10showRatingDialog(level);
    await _showNotification();

    await GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: level);
    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'success'});
    RandomLevelList.getInstance().addRecord(true, isNewLevel);
  }

  @override
  void skipSuccess() async {
    //打点
    umengEvent(name: "game_skip_success", label: "${level + 1}_${umentTag}_${3 - hintCount}");

    await _showNotification();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: level);
    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'success'});
    RandomLevelList.getInstance().addRecord(true, isNewLevel);

    nextLevel();
  }

  @override
  void nextLevel() async {
    super.nextLevel();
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
    await RandomLevelList.getInstance().addRecord(false, true);
    baseBean = RandomLevelList.getInstance().getGameBean(level, remoteConfigModel);
    umentTag = gameProfile.umentTag;
    paintBoardModel.clear();

    loadGameResources();
  }

  @override
  void saveHintRecord(int hintRecord) {
    GameHelper.saveLightBulbCount(hintRecord, customsPass: level);
  }

  ///引导时改变当前状态
  void changeTutorial(bool b) {
    paintBoardModel.lock = b;
    isShowTutorial = b;
    model.refresh();
  }

  Future _showNotification() async {
    //过关时，刷新宠物等级
    if (await petModel.logic.updateLevel(level + 1)) return;

    if (await lockModeModel.logic
        .passLevel(level + 1, onNext: () => gameLevelTitleModel.resetHideLevelTitle(isRefresh: true))) return;

    //显示超过多少的标签
    if (await gameLevelTitleModel.showMoreThanLabel(model.customsPass)) return;
  }

  @override
  bool get isAllPassCustoms => level >= gameNormalList.length - 1;

  @override
  int get gameMode => normalMode;
}
