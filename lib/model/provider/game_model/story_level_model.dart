import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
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
    BuriedPointUtils.instance.gtStartPlay(_model.gameMode, _model.isContinue, _model.customsPass);
  }

  void answerCorrect() async {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.clearTitleExplain();

    //保存最大值 判断是否是新关卡需要
    await _saveMaximum();

    Future.delayed(Duration.zero, () {
      storySchedule++;
      storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);
      _model.refresh();

      BuriedPointUtils.instance.gtEndPlay("完成", _model.gameMode, _model.isContinue, _model.customsPass);

      if (storySchedule >= gameStory.profileList.length) {
        ///最后一关
        storyProvider.addMaterial(gameStory.title, 0, hintCountConfig);
        _saveCustomsPass(_model.customsPass);
      }
    });
  }

  void skipSuccess() async {
    //保存最大值 判断是否是新关卡需要
    await _saveMaximum();

    storySchedule++;
    storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);

    BuriedPointUtils.instance.gtEndPlay("完成", _model.gameMode, _model.isContinue, _model.customsPass);

    nextLevel();
  }

  Future nextLevel() async {
    if (storySchedule >= gameStory.profileList.length) {
      ///最后一关
      storyProvider.addMaterial(gameStory.title, 0, hintCountConfig);
      _saveCustomsPass(_model.customsPass);

      var gameEnd = await TranslationHelper.translationTitle(_model.context, gameStory.endTitle);
      showTransitionAnim(_model.context, [gameEnd], () {
        PageConfig.instance.startStoryEndPage(_model.context, _model.customsPass, replace: true);
      });
      return;
    }

    _model.hintCount = hintCountConfig;
    _model.clearPaintBoard();
    _model.paintBoardModel.lock = false;
    _model.gameStatus = GameStatus.normal;
    _model.multipleAnswerModel.clearMultipleAnswer();
    _model.loadGameProfile();
  }

  double calculateProgressLength(double width) {
    return (width / gameStory.profileList.length) * storySchedule;
  }

  void _saveCustomsPass(int pass) async {
    var sp = await SpUtil.instance;
    var defaultPasss = sp.get(SharedPreferencesKeys.storyCustomsPass) ?? 0;

    if (pass == defaultPasss) {
      sp.putInt(SharedPreferencesKeys.storyCustomsPass, pass + 1);
    }
  }

  Future _saveMaximum() async {
    var sp = await SpUtil.instance;
    var maximum = sp.getInt('maximum_${gameStory.title}') ?? 0;
    //新关卡
    if (storySchedule >= maximum) sp.putInt('maximum_${gameStory.title}', storySchedule + 1);
  }

  void dispose(){
    _model = null;
  }
}
