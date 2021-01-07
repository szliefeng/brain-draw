import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';
import 'package:supercharged/supercharged.dart';

class BaseEraseDraw extends BaseGame {

  PetModel petModel;

  LockModeModel lockModeModel;

  PetRewardedLevelModel petRewardedLevelModel;

  GameTimingModeModel gameTimingModeModel;

  Timer timer;

  bool isShowTutorial = false;

  EraseBean get eraseBean => baseBean as EraseBean;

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

    baseBean = gameNormalList[level];
    umentTag = eraseBean.umentTag;

    gameLevelTitleModel.initTitleData();
    gameDrawTipModel.initStrokeNum();

    gameDrawTipModel.noOperationShake(onNext: () {
      gameLevelTitleModel.showLookNewPetTip();

      gameStatus = GameStatus.error;
      model.refresh();
    });

    //事件
    FlutterUmplus.startLevel("${umentTag}");

    gameLikeModel.hasLike(umentTag);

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

  ///使用提示
  @override
  Future<bool> usingTips() async {
    return false;
  }

  @override
  Future<void> answerCorrect() async {
    gameStatus = GameStatus.correct;
    model.refresh();

    // LevelShowDialogHelper.level10showRatingDialog(level);
    // await _showNotification();

    await GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: level);
    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'success'});
    RandomLevelList.getInstance().addRecord(true, isNewLevel);

    level++;
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }

    var isShow = await petRewardedLevelModel.showRewardedDialog(context, type: PetRewardedPopType.passLevel, replace: true);

    if (!isShow) {
      //恢复默认配置，并且加载下一关的数据
      hintCount = hintCountConfig;
      gameStatus = GameStatus.normal;

      loadGameResources();
      model.refresh();
    }
  }

  @override
  void restartGame() async {
    super.restartGame();
    await RandomLevelList.getInstance().addRecord(false, true);
    baseBean = RandomLevelList.getInstance().getGameProfileBean(level, remoteConfigModel);

    loadGameResources();
  }

  @override
  int get gameMode => eraseMode;
}
