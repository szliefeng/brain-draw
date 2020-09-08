import 'dart:async';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/unity_helper.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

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
        var model = Provider.of<GlobalModel>(_model.context, listen: false);
        unityHelper.setLanguage(model.currentLocale?.toLanguageTag() ?? '');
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

  ///提示成功
  void hintSuccess() {
    debugPrint("hintSuccess");
    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.ballCustomsPass, pass: _model.customsPass);
    nextLevel();
  }

  ///下一关
  void nextLevel() {
    if (_model.customsPass >= gameBallList.length - 1) {
      showToast('没有了');
      Navigator.pop(_model.context);
      return;
    }

    _model.hintCount = ballsCountConfig;
    _model.gameStatus = GameStatus.normal;
    _model.loadGameProfile(level: _model.customsPass + 1);

    unityHelper.nextLevel(gameBallsBean.levelId);
  }

  ///回答正确
  void answerCorrect() async {
    _model.gameStatus = GameStatus.correct;
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    GameHelper.saveCustomsPass(key: SharedPreferencesKeys.ballCustomsPass, pass: _model.customsPass);
  }

  void dispose() {
    _timer?.cancel();
  }
}
