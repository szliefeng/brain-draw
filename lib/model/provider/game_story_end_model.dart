import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/cupertino.dart';

class GameStoryEndModel extends ChangeNotifier {
  bool isEvaluation = false;

  int storyIndex;

  void haveEvaluation(BuildContext context, String evaluation) {
    MusicPlayUtil.playButtonMusic(context);
    umengEvent(
        name: "story_evaluation",
        map: {"storyName": "${gameStoryList[storyIndex].title}", "storyEvaluation": evaluation});
    isEvaluation = true;
    notifyListeners();
  }

  void playAgain(BuildContext context) {
    MusicPlayUtil.playButtonMusic(context);
    umengEvent(name: "story_end_play_again", label: gameStoryList[storyIndex].title);
    PageConfig.instance.startGamePage(context, selectLevel: storyIndex, gameStory: storyGame, replace: true);
  }

  void popHome(BuildContext context) {
    MusicPlayUtil.playButtonMusic(context);
    umengEvent(name: "story_end_return", label: gameStoryList[storyIndex].title);
    Navigator.of(context).pop();
  }
}
