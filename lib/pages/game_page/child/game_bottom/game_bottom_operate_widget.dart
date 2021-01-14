import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/child/game_bottom/game_next_level_bottom.dart';
import 'package:bestBrain/pages/game_page/child/game_bottom/game_draw_bottom.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      selector: (context, model) => model.baseGame.isCorrect,
      builder: (context, isCorrect, child) => isCorrect
          ? GameNextLevelBottom(Provider.of<GameModel>(context, listen: false).baseGame.isNewLevel)
          : GameDrawBottom(),
    );
  }
}

