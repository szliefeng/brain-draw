import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameCongratulationsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    if(model.isGameStatusCorrect){
      MusicPlayUtil.onceVibration(context);
    }
    return model.isGameStatusCorrect
        ? FlareActor(
            "assets/animations/congratulations.flr",
            alignment: Alignment.center,
            fit: BoxFit.cover,
            animation: "congratulations",
      antialias: false,
          )
        : SizedBox.shrink();
  }
}
