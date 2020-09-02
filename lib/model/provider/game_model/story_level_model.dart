import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';

class StoryLevelModel {
  GameModel _model;

  ///故事进度
  int storySchedule = 0;

  GameStoryBean gameStory;

  StoryDbProvider storyProvider;

  StoryLevelModel(this._model);

  void loadGameProfile() {
    _model.changeTutorial(false);
  }

  void answerCorrect() async {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    Future.delayed(Duration.zero,(){
      storySchedule++;
      storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);
    });
  }

  void hintSuccess(){
    storySchedule++;
    storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);

    nextLevel();
  }

  void nextLevel() async{
    if (storySchedule >= gameStory.profileList.length) {
      ///最后一关
      storyProvider.addMaterial(gameStory.title, 0, hintCountConfig);

      var gameEnd = await TranslationHelper.translationTitle(_model.context, gameStory.endTitle);
      showTransitionAnim(_model.context, [gameEnd], () {
        PageConfig.instance.startStoryEndPage(_model.context, _model.customsPass,replace: true);
      });
      return;
    }

    _model.hintCount = hintCountConfig;
    _model.clearPaintBoard();
    _model.paintBoardModel.lock = false;
    _model.gameStatus = GameStatus.normal;
    _model.loadGameProfile();
  }


}
