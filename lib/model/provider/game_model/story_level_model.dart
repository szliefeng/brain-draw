import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/cupertino.dart';

class StoryLevelModel {
  GameModel _model;

  StoryLevelModel(this._model);

  void loadGameProfile() {
    _model.changeTutorial(false);
  }

  void nextStorySchedule() async {
    if (_model.storySchedule == _model.gameStory.profileList.length - 1) {
      ///最后一关
      _model.storyProvider.addMaterial(_model.gameStory.title, 0, hintCountConfig);

      var gameEnd = await TranslationHelper.translationTitle(_model.context, _model.gameStory.endTitle);
      showTransitionAnim(_model.context, [gameEnd], () {
        PageConfig.instance.startStoryEndPage(_model.context, _model.customsPass,replace: true);
      });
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
