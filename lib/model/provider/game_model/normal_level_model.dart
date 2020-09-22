import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';

class NormalLevelModel {
  GameModel _model;

  bool isShowTutorial = true;

  NormalLevelModel(this._model);

  void loadGameProfile() {
    _model.gameLevelTitleModel.showMoreThanLabel(_model.customsPass);

    ///打点开启第一关
    LevelShowDialogHelper.level1TrackEvent(_model.customsPass);

    //第三关
    _model.timer = Timer(Duration(milliseconds: 1000), () {
      LevelShowDialogHelper.showDefaultRewardDialog(_model.context, _model.customsPass);
    });

    //第9关，自动打开答案区域的弹框
    LevelShowDialogHelper.autoShowAnswerAreaTipDialog(_model.context, _model.customsPass);

    //当在第10关的时候要弹出一个去评价的弹窗。
    LevelShowDialogHelper.level10showRatingDialog(_model.customsPass, _model.context);

    if ((_model.customsPass + 1) == int.tryParse(_model.remoteConfigModel.tutorialStory[0])) {
      LevelShowDialogHelper.level5showTutorialDialog(
          _model.remoteConfigModel.tutorialStory[1] == "true", _model.isStartHome, _model.context);
    }

    //当在第6关的时候弹出一个统计用户选择模式的弹窗。
    LevelShowDialogHelper.level6showRatingDialog(
        _model.customsPass, _model.context, _model.remoteConfigModel.openModeStatistics);

    //显示提示引导教程，第二关
    LevelShowDialogHelper.showTipTutorial(_model, _model.timer);

    //第一关
    LevelShowDialogHelper.firstShowTutorialDialog(_model.context, _model.customsPass, _model.timer,(){
      _model.gameLevelTitleModel.showCartoonsDefaultDiscourse(_model);
    });

    //配置特定关卡弹出的奖励label
    if (_model.hintCount == hintCountConfig) {
      _model.remoteConfigModel.configLevel(_model.context, _model.customsPass + 1);
    }

    //奖励关卡送道具
    _model.timer = Timer(Duration(milliseconds: 1000), () {
      LevelShowDialogHelper.showRewardLevelListDialog(_model.context, _model.customsPass,_model.remoteConfigModel.rewardLevelList);
    });
  }

  void answerCorrect() {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
  }

  void skipSuccess() {
    //打点
    umengEvent(
        name: "game_using_tips_v4",
        label: "${_model.customsPass + 1}_${_model.gameProfile.umentTag}_${3 - _model.hintCount}");

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
    _model.nextLevel();
  }

  void nextLevel() {
    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(_model.context, replace: true);
      return;
    }

    //恢复默认配置，并且加载下一关的数据
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.normal;
    // _model.loadGameProfile();
    _model.loadGameProfile(level: _model.customsPass + 1);

    _model.clearPaintBoard();
    _model.paintBoardModel.lock = false;
  }

  ///是否通过所有关卡
  bool get isAllPassCustoms => _model.customsPass >= gameNormalList.length - 1;
}
