import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';

class GameStoryEndModel extends ChangeNotifier {
  bool isEvaluation = false;

  int storyIndex;

  void haveEvaluation(BuildContext context, String evaluation) {
    FeedbackUtil.click();
    umengEvent(
        name: "story_evaluation",
        map: {"storyEvaluation": "${gameStoryList[storyIndex].title}/$evaluation"});
    isEvaluation = true;
    notifyListeners();
  }

  void playAgain(BuildContext context) {
    FeedbackUtil.click();
    umengEvent(name: "story_end_play_again", label: gameStoryList[storyIndex].title);
    umengEvent(name: "play_game_mode", map: {"mode": "story", "type": "GameComplete"});
    PageConfig.instance.startGamePage(context, selectLevel: storyIndex, gameMode: storyMode, replace: true);
  }

  void popHome(BuildContext context) {
    FeedbackUtil.click();
    umengEvent(name: "story_end_return", label: gameStoryList[storyIndex].title);
    Navigator.of(context).pop();
  }
}
