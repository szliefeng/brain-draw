import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:flutter/cupertino.dart';

class NormalLevelModel {
  GameModel _model;

  bool isShowTutorial = true;

  NormalLevelModel(this._model);

  void loadGameProfile() {
    ///打点开启第一关
    LevelShowDialogHelper.level1TrackEvent(_model.customsPass);

    //第三关
    LevelShowDialogHelper.showDefaultRewardDialog(_model.context, _model.customsPass);

    //当在第10关的时候要弹出一个去评价的弹窗。
    LevelShowDialogHelper.level10showRatingDialog(_model.customsPass, _model.context);

    //当在第6关的时候弹出一个统计用户选择模式的弹窗。
    LevelShowDialogHelper.level6showRatingDialog(_model.customsPass, _model.context, _model.remoteConfigModel.openModeStatistics);

    //显示提示引导教程，第二关
    LevelShowDialogHelper.showTipTutorial(_model, _model.timer);

    //第一关
    LevelShowDialogHelper.firstShowTutorialDialog(_model.context, _model.customsPass, _model.timer);

    //配置特定关卡弹出的奖励label
    if (_model.hintCount == hintCountConfig) {
      _model.remoteConfigModel.configLevel(_model.context, _model.customsPass + 1);
    }

    //奖励关卡送道具
    LevelShowDialogHelper.showRewardLevelListDialog(_model.context, _model.customsPass, _model.remoteConfigModel.rewardLevelList);
  }

  void answerCorrect() async {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    await _showNotification();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
  }

  void skipSuccess() async {
    //打点
    umengEvent(name: "game_using_tips_v4", label: "${_model.customsPass + 1}_${_model.gameProfile.umentTag}_${3 - _model.hintCount}");

    await _showNotification();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
    nextLevel();
  }

  void nextLevel() {
    if (isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(_model.context, replace: true);
      return;
    }

    //恢复默认配置，并且加载下一关的数据
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.normal;
    _model.clearPaintBoard();
    _model.paintBoardModel.lock = false;
    _model.multipleAnswerModel.clearMultipleAnswer();
    _model.loadGameProfile();
  }

  ///是否通过所有关卡
  bool get isAllPassCustoms => _model.customsPass >= gameNormalList.length - 1;

  Future _showNotification() async {
    //过关时，刷新宠物等级
    if (await _model.petModel.logic.updateLevel(_model.customsPass + 1)) return;

    // if (_model.customsPass + 1 >= int.tryParse(_model.remoteConfigModel.tutorialBall[0]) &&
    //     _model.remoteConfigModel.tutorialBall[1] == "true" &&
    //     !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialBall)) {
    //   //引导球球
    //   AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showTutorialBall);
    //   NotificationConfig.instance.showTutorialBall(_model.context);
    //   return;
    // }
    //
    // if (_model.customsPass + 1 >= int.tryParse(_model.remoteConfigModel.tutorialFeature[0]) &&
    //     _model.remoteConfigModel.tutorialFeature[1] == "true" &&
    //     !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialFeature)) {
    //   //引导大侦探
    //   AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showTutorialFeature);
    //   NotificationConfig.instance.showTutorialDetective(_model.context);
    //   return;
    // }
    //
    // if (_model.customsPass + 1 >= int.tryParse(_model.remoteConfigModel.tutorialStory[0]) &&
    //     _model.remoteConfigModel.tutorialStory[1] == "true" &&
    //     !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialStory)) {
    //   //引导剧情
    //   AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showTutorialStory);
    //   NotificationConfig.instance.showTutorialStory(_model.context);
    //   return;
    // }

    if(await _model.lockModeModel.logic.passLevel(_model.customsPass + 1, onNext: () => _refusedEnterStory())) return;

    //显示超过多少的标签
    if (await _model.gameLevelTitleModel.showMoreThanLabel(_model.customsPass)) return;
  }

  void _refusedEnterStory() {
    if(_model != null){
      _model.gameLevelTitleModel.resetHideLevelTitle(_model.customsPass, _model.remoteConfigModel.timeLaterHideLevelTitle,isRefresh: true);
    }
  }

  void dispose(){
    _model = null;
  }
}
