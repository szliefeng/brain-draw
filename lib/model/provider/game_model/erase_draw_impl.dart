import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';
import 'package:supercharged/supercharged.dart';

class EraseDrawImpl extends BaseGame {
  PetModel petModel;

  LockModeModel lockModeModel;

  PetRewardedLevelModel petRewardedLevelModel;

  GameTimingModeModel gameTimingModeModel;

  Timer timer;

  bool isShowTutorial = false;

  EraseBean get eraseBean => baseBean as EraseBean;

  bool _isShowTip = false;

  bool get isShowTip => _isShowTip;

  set isShowTip(bool isShow) {
    this._isShowTip = isShow;
    model.refresh();
  }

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
    baseBean = gameNormalList[level];

    if (baseBean is GameProfileBean) {
      model.switchBaseGame(normalMode, level);
      return;
    }

    gameTimingModeModel.resetTimingLevelTitle(context, level, isNewLevel);
    gameLevelTitleModel.resetHideLevelTitle();

    var sp = await SpUtil.instance;
    var custom = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    hintCount = eraseTipCount;
    _isShowTip = false;

    isNewLevel = level >= custom;
    umentTag = eraseBean.umentTag;

    gameLevelTitleModel.initTitleData();
    gameLikeModel.hasLike(umentTag);

    //事件
    FlutterUmplus.startLevel("${umentTag}");
    BuriedPointUtils.instance.gtStartPlay(gameMode, isContinue, level);
    analyticsEvent(name: 'level_start', map: {'level_name': umentTag});
  }

  ///使用提示
  @override
  Future<bool> usingTips() async {
    var method = '第一次提示';

    var isSkip = Provider.of<PlayerModel>(context, listen: false).logic.useLight(1, method: method);

    if (isSkip) {
      //表示可以使用tip提示
      hintRecordCount++;

      hintSuccess();
      return true;
    } else {
      var bool = await checkSignInToday();
      var sp = await SpUtil.instance;
      var isShow = sp.getBool(SharedPreferencesKeys.isShowSignIn) ?? false;
      if (bool && remoteConfigModel.tipToSignInPage && !isShow) {
        PageConfig.instance.startSignInPage(context);
        sp.putBool(SharedPreferencesKeys.isShowSignIn, true);
      } else {
        //是否成功看完激励广告。
        var isReward = await showPromptDialog(context, gameMode);
        if (isReward) {
          _isShowTip = true;
          hintSuccess();
        }
        return true;
      }
    }
  }

  @override
  void answerCorrect() async {
    gameStatus = GameStatus.correct;
    model.refresh();

    // LevelShowDialogHelper.level10showRatingDialog(level);
    // await _showNotification();

    await GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: level);
    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'success'});
    RandomLevelList.getInstance().addRecord(true, isNewLevel);
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    debugPrint('nextLevel');
    level++;

    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }

    var isShow = await petRewardedLevelModel.showRewardedDialog(context, type: PetRewardedPopType.passLevel, replace: true);

    if (!isShow) {
      //恢复默认配置，并且加载下一关的数据
      hintCount = eraseTipCount;
      _isShowTip = false;
      gameStatus = GameStatus.normal;

      loadGameResources();
      model.refresh();
    }
  }

  @override
  void restartGame() async {
    super.restartGame();
    await RandomLevelList.getInstance().addRecord(false, true);
    baseBean = RandomLevelList.getInstance().getGameBean(level, remoteConfigModel);

    loadGameResources();
  }

  @override
  int get gameMode => eraseMode;

  void hintSuccess() {
    hintCount--;
    umengEvent(name: "game_using_tips_v4", label: "${level + 1}_${umentTag}_${3 - hintCount}");

    ///去掉奖励label的显示
    remoteConfigModel.cancel();
    model.refresh();
  }
}
