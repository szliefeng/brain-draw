import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/utils/unity_helper.dart';

const String TYPE_SET_LEVEL_TITLE = "setLevelTitle";
const String TYPE_COMPLETE = "complete";
const String TYPE_ERROR_MESSAGE = "errorMessage";

class BallsLevelModel {
  GameModel _model;

  GameBallsBean gameBallsBean;

  UnityHelper unityHelper;

  bool show = false; //第一次Unity启动页直接显示，之后先隐藏

  Timer _timer;

  BallsLevelModel(this._model) {
    unityHelper = UnityHelper(
      onCreate: () {
        unityHelper.setLanguage(getLocale(_model.context).toLanguageTag());
        unityHelper.startLevel(gameBallsBean.levelId);
      },
      onSuccess: answerCorrect,
      onUpdateLevelTitle: loadingLevelTitle,
      onShow: _show,
    );
  }

  void _show() {
    _timer?.cancel();
    //延时50再显示，避免闪黑屏
    _timer = Timer(const Duration(milliseconds: 50), () {
      show = true;
      _model.refresh();
    });
  }

  void loadGameProfile() {
    _model.changeTutorial(false);
  }

  ///加载标题
  void loadingLevelTitle(String title) {
    _model.gameDrawAnswerModel.titleExplain = title??"";
    _model.gameDrawAnswerModel.refresh();
  }

  ///底部按钮清除
  void bottomClear() {
    unityHelper.reset(gameBallsBean.levelId);
  }

  void hintSuccess(){
    //提示的时候，清空已经画的内容
    unityHelper.reset(gameBallsBean.levelId);
    unityHelper.setTipStatus();
  }

  ///跳过成功
  void skipSuccess() {
    if(_model.startGameMode == normalMode){
      GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
    }else{
      GameHelper.saveBallCustomsPass(key: SharedPreferencesKeys.ballCustomsPass, pass: _model.customsPass);
    }

    _model.nextLevel();
  }

  ///下一关
  void nextLevel()async {
    if (_model.startGameMode == ballsMode && _model.customsPass >= gameBallList.length - 1) {
      PageConfig.instance.startGameCompletePage(_model.context, replace: true, gameModel: ballsMode);
      return;
    }

    _model.hintCount = ballsCountConfig;
    _model.gameStatus = GameStatus.normal;
    // await _model.loadGameProfile();
    await _model.loadGameProfile(level: _model.customsPass + 1);

    unityHelper.nextLevel(gameBallsBean.levelId);
  }

  ///回答正确
  void answerCorrect() async {
    _model.gameStatus = GameStatus.correct;
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    if(_model.startGameMode == normalMode){
      GameHelper.saveCustomsPass(key: SharedPreferencesKeys.customsPass, pass: _model.customsPass);
    }else{
      GameHelper.saveBallCustomsPass(key: SharedPreferencesKeys.ballCustomsPass, pass: _model.customsPass);
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}
