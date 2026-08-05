import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/story_helper.dart';
import 'package:bestBrain/widgets/story_end_anim.dart';
import 'package:flutter/cupertino.dart';

class GameStoryEndModel extends ChangeNotifier {
late   int storyIndex;

late   int page;

  bool watchEnd = false;

  initPage(int page) async {
    this.page = page;
    this.watchEnd = await StoryHelper.isFinishAllStory(gameStoryList[storyIndex].title!);
    notifyListeners();
  }

  void haveEvaluation(BuildContext context, String evaluation) {
    FeedbackUtil.click();
    umengEvent(
        name: "story_evaluation",
        map: {"storyEvaluation": "${gameStoryList[storyIndex].title}/$evaluation"});
    page = 2;
    notifyListeners();
  }

  void playAgain(BuildContext context) async {
    FeedbackUtil.click();
    umengEvent(name: "story_end_play_again", label: gameStoryList[storyIndex].title);
    umengEvent(name: "play_game_mode", map: {"mode": "story", "type": "GameComplete"});
    StoryDbProvider db = StoryDbProvider();
    await db.addMaterial(gameStoryList[storyIndex].title!, 0, hintCountConfig);

    PageConfig.instance.startGamePage(context, selectLevel: storyIndex, gameMode: storyMode, replace: true);
  }

  void popHome(BuildContext context) {
    FeedbackUtil.click();
    umengEvent(name: "story_end_return", label: gameStoryList[storyIndex].title);
    Navigator.of(context).pop();
  }

  void seeEnding(BuildContext context) {
    umengEvent(name: 'see_ending', label: '${gameStoryList[storyIndex].title}');
    showStoryEndAnim(context, gameStoryList[storyIndex].endImages!, () {
      page = 2;
      watchEnd = true;
      notifyListeners();
      StoryHelper.finishAllStory(gameStoryList[storyIndex].title!);
    });
  }

  String getSeeEndingText(BuildContext context) {
      var text;
      switch (storyIndex) {
        case 0:
          text = S.of(context).princeEndTitle + S.of(context).doYouWantToCheckTheEnding;
          break;
        default:
          text = S.of(context).doYouWantToCheckTheEnding;
      }
      return text;
  }
}
