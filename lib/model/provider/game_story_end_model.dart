import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/cupertino.dart';

class GameStoryEndModel extends ChangeNotifier{

  bool isEvaluation = false;

  int storyIndex;

  void haveEvaluation(){
    isEvaluation = true;
    notifyListeners();
  }

  void playAgain(BuildContext context){
    PageConfig.instance.startGamePage(context, selectLevel: storyIndex, gameStory: storyGame,replace: true);
  }

  void popHome(BuildContext context){
    Navigator.of(context).pop();
  }

}