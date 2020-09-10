import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameCongratulationsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
        selector: (context, model) => model.isGameStatusCorrect,
        builder: (context, isShow, child) {
          if (isShow) {
            MusicPlayUtil.onceVibration(context);
          }

          return isShow
              ? FlareActor(
                  "assets/animations/congratulations.flr",
                  alignment: Alignment.center,
                  fit: BoxFit.cover,
                  animation: "congratulations",
                  antialias: false,
                )
              : SizedBox.shrink();
        });
  }
}
