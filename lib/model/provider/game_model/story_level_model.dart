import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/cupertino.dart';

class StoryLevelModel {

  GameModel _model;

  StoryLevelModel(this._model);

  void loadGameProfile(){
    _model.changeTutorial(false);
  }

  void nextStorySchedule(){
    if(_model.storySchedule == _model.gameStory.profileList.length - 1){
      ///最后一关
      debugPrint("游戏模式最后一关");
      _model.storyProvider.addMaterial(_model.gameStory.title, 0, hintCountConfig);
      return;
    }

    _model.storySchedule++;
    _model.hintCount = hintCountConfig;
    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.passLevel();
    _model.paintBoardModel.lock = false;
    _model.gameStatus = GameStatus.normal;
    _model.loadGameProfile();

    _model.storyProvider.addMaterial(_model.gameStory.title, _model.storySchedule, hintCountConfig);
  }

}