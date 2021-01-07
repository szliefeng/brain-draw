import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'child/game_next_level_bottom.dart';
import 'child/game_tool_bottom.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, Tuple2>(
      selector: (context, model) => Tuple2(model.baseGame.isCorrect, model.isEraseMode),
      builder: (context, tuple, child) => tuple.item1
          ? GameNextLevelBottom(Provider.of<GameModel>(context, listen: false).baseGame.isNewLevel)
          : tuple.item2 == true
              ? Container(width: 45, height: 60, color: Colors.red)
              : GameToolBottom(),
    );
  }
}
