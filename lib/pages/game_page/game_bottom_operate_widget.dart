import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'child/game_next_level_bottom.dart';
import 'child/game_tool_bottom.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GameModel, Tuple2>(
        selector: (context, model) => Tuple2(model.gameStatus, model.isNewLevel),
        builder: (context, tuple, child) => tuple.item1 == GameStatus.correct ? GameNextLevelBottom(tuple.item2) : GameToolBottom(),
      ),
    );
  }
}
