import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';

class BallsLevelModel{

  GameModel _model;

  BallsLevelModel(this._model);

  void loadGameProfile(){
    _model.changeTutorial(false);
  }

  ///加载标题
  void loadingLevelTitle(String title){
    _model.gameDrawAnswerModel.titleExplain = title;
    _model.refresh();
    debugPrint("balls loading LevelTitle");
  }

  ///底部按钮清除
  void bottomClear(){
    debugPrint("balls clear");
  }

  ///提示成功
  void hintSuccess(){
    debugPrint("hintSuccess");
    nextLevel();
  }

  ///下一关
  void nextLevel(){
    debugPrint("nextLevel");

    _model.hintCount = ballsCountConfig;
    _model.gameStatus = GameStatus.normal;
    _model.loadGameProfile(level: _model.customsPass + 1);
  }

  ///回答正确
  void answerCorrect() async {
    _model.gameStatus = GameStatus.correct;
    _model.refresh();
    debugPrint("answerCorrect");
  }
  
}