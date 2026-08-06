import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/image_cache_utils.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:bestBrain/utils/story_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:bestBrain/utils/feedback_util.dart';

class StoryDrawImpl extends BaseDrawGame {
  ///故事进度
  int storySchedule = 0;

late   GameStoryBean gameStory;

late   StoryDbProvider storyProvider;

  @override
  void startGame(int level) {
    super.startGame(level);
    storyProvider = StoryDbProvider();
    gameStory = gameStoryList[level];
  }

  @override
  void loadGameResources() async {
    clearMemoryImageCache();

    hintCount = hintCountConfig;

    var storyDb = await storyProvider.queryStory(gameStory.title!);
    if (storyDb != null) {
      storySchedule = storyDb.schedule;
      hintCount = storyDb.lightBulbNum;
    }
    baseBean = gameStory.profileList![storySchedule];

    umentTag = gameProfile.umentTag;

    //是否是没玩过的关卡
    var sp = await SpUtil.instance;
    var maximum = sp.getInt('maximum_${gameStory.title}') ?? 0;
    isNewLevel = storySchedule >= maximum;

    super.loadGameResources();
    BuriedPointUtils.instance.gtStartPlay(gameMode, isContinue, level);
    gameLevelTitleModel.resetHideLevelTitle();
    if (storySchedule == 0) {
      Future.delayed(Duration(seconds: 4), () {
        gameLevelTitleModel.resetHideLevelTitle();
      });
    }
  }

  @override
  void answerCorrect() async {
    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;
    FeedbackUtil.pass();

    clearPaintBoard();
    gameLevelTitleModel.clearLevelTitle();
    gameLevelTitleModel.loadEndTitle();

    //保存最大值 判断是否是新关卡需要
    await _saveMaximum();

    Future.delayed(Duration.zero, () async {
      storySchedule++;
      await storyProvider.addMaterial(gameStory.title!, storySchedule, hintCountConfig);
      model.refresh();

      BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);
    });
  }

  @override
  void skipSuccess() async {
    //保存最大值 判断是否是新关卡需要
    await _saveMaximum();

    storySchedule++;
    await storyProvider.addMaterial(gameStory.title!, storySchedule, hintCountConfig);

    BuriedPointUtils.instance.gtEndPlay("完成", gameMode, isContinue, level);

    nextLevel();
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    if (isAllPassCustoms) {
      var gameEnd = await TranslationHelper.translationTitle(context, gameStory.endTitle!);
      showTransitionAnim(context, [gameEnd], () async {
        if (gameStory!.isStoryOver == true) {
          if (gameStory.endImages == null) {
            PageConfig.instance.startStoryEndPage(context, level, page: 2);
          } else {
            /// 故事已完结,判断是否看过结尾
            final isFinish = await StoryHelper.isFinishAllStory(gameStory.title!);
            if (isFinish) {
              PageConfig.instance.startStoryEndPage(context, level, page: 4);
            } else {
              PageConfig.instance.startStoryEndPage(context, level, page: 3);
            }
          }
        } else {
          /// 故事未完结，有续集
          PageConfig.instance.startStoryEndPage(context, level, page: 1, replace: true);
        }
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
  bool get isAllPassCustoms => storySchedule >= gameStory.profileList!.length;

  @override
  void saveHintRecord(int hintRecord) {
    storyProvider.addMaterial(gameStory.title!, storySchedule, hintRecord);
  }

  Future _saveMaximum() async {
    var sp = await SpUtil.instance;
    var maximum = sp.getInt('maximum_${gameStory.title}') ?? 0;
    //新关卡
    if (storySchedule >= maximum) sp.putInt('maximum_${gameStory.title}', storySchedule + 1);
  }
}
