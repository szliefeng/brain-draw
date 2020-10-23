import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'child/game_next_level_bottom.dart';
import 'child/game_tool_bottom.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GameModel, GameStatus>(
        selector: (context, model) => model.gameStatus,
        builder: (context, gameStatus, child) => gameStatus == GameStatus.correct ? GameNextLevelBottom() : GameToolBottom(),
      ),
    );
  }
}
