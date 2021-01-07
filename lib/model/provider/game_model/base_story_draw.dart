import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';

class BaseStoryDraw extends BaseDrawGame {
  ///故事进度
  int storySchedule = 0;

  GameStoryBean gameStory;

  StoryDbProvider storyProvider;

  @override
  void startGame(int level) {
    super.startGame(level);
    storyProvider = StoryDbProvider();
    gameStory = gameStoryList[level];
  }

  @override
  void loadGameResources() async{
    hintCount = hintCountConfig;

    var storyDb = await storyProvider.queryStory(gameStory.title);
    if (storyDb != null) {
      storySchedule = storyDb.schedule;
      hintCount = storyDb.lightBulbNum;
    }
    gameProfile = gameStory.profileList[storySchedule];

    umentTag = gameProfile.umentTag;

    //是否是没玩过的关卡
    var sp = await SpUtil.instance;
    var maximum = sp.getInt('maximum_${gameStory.title}') ?? 0;
    isNewLevel = storySchedule >= maximum;

    super.loadGameResources();
    BuriedPointUtils.instance.gtStartPlay(gameMode, isContinue, level);
  }

  @override
  void answerCorrect() async {
    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;

    clearPaintBoard();
    gameDrawAnswerModel.clearTitleExplain();

    //保存最大值 判断是否是新关卡需要
    await _saveMaximum();

    Future.delayed(Duration.zero, () {
      storySchedule++;
      storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);
      model.refresh();

      BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);

      if (storySchedule >= gameStory.profileList.length) {
        ///最后一关
        storyProvider.addMaterial(gameStory.title, 0, hintCountConfig);
        _saveCustomsPass(level);
      }
    });
  }

  @override
  void hintSuccess() async {
    super.hintSuccess();
    //保存最大值 判断是否是新关卡需要
    await _saveMaximum();

    storySchedule++;
    storyProvider.addMaterial(gameStory.title, storySchedule, hintCountConfig);

    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);

    nextLevel();
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    if (isAllPassCustoms) {
      ///最后一关
      storyProvider.addMaterial(gameStory.title, 0, hintCountConfig);
      _saveCustomsPass(level);

      var gameEnd = await TranslationHelper.translationTitle(context, gameStory.endTitle);
      showTransitionAnim(context, [gameEnd], () {
        PageConfig.instance.startStoryEndPage(context, level, replace: true);
      });
      return;
    }

    hintCount = hintCountConfig;
    clearPaintBoard();
    paintBoardModel.lock = false;
    gameStatus = GameStatus.normal;
    loadGameResources();
  }

  @override
  int get gameMode => storyMode;

  @override
  bool get isAllPassCustoms => storySchedule >= gameStory.profileList.length;

  @override
  void saveHintRecord(int hintRecord) {
    storyProvider.addMaterial(gameStory.title, storySchedule, hintRecord);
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
}
