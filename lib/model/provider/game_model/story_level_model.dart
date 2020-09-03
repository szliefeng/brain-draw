import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/cupertino.dart';

class StoryLevelModel {
  GameModel _model;

  StoryLevelModel(this._model);

  void loadGameProfile() {
    _model.changeTutorial(false);
  }

  void answerCorrect() async {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.passLevel();

    Future.delayed(Duration.zero, () {
      _model.storySchedule++;
      _model.storyProvider.addMaterial(_model.gameStory.title, _model.storySchedule, hintCountConfig);
      _model.refresh();

      if (_model.storySchedule >= _model.gameStory.profileList.length) {
        ///最后一关
        _model.storyProvider.addMaterial(_model.gameStory.title, 0, hintCountConfig);
        _saveCustomsPass(_model.customsPass);
      }
    });
  }

  void hintSuccess() {
    _model.storySchedule++;
    _model.storyProvider.addMaterial(_model.gameStory.title, _model.storySchedule, hintCountConfig);

    nextLevel();
  }

  void nextLevel() async {
    if (_model.storySchedule >= _model.gameStory.profileList.length) {
      ///最后一关
      _model.storyProvider.addMaterial(_model.gameStory.title, 0, hintCountConfig);
      _saveCustomsPass(_model.customsPass);

      var gameEnd = await TranslationHelper.translationTitle(_model.context, _model.gameStory.endTitle);
      showTransitionAnim(_model.context, [gameEnd], () {
        PageConfig.instance.startStoryEndPage(_model.context, _model.customsPass, replace: true);
      });
      return;
    }

    _model.hintCount = hintCountConfig;
    _model.clearPaintBoard();
    _model.paintBoardModel.lock = false;
    _model.gameStatus = GameStatus.normal;
    _model.loadGameProfile();
  }

  double calculateProgressLength(double width) {
      return (width / _model.gameStory.profileList.length) * _model.storySchedule;
  }

  void _saveCustomsPass(int pass) async {
    var sp = await SpUtil.instance;
    var defaultPasss = sp.get(SharedPreferencesKeys.storyCustomsPass) ?? 0;

    if (pass == defaultPasss) {
      sp.putInt(SharedPreferencesKeys.storyCustomsPass, pass + 1);
    }
  }
}
