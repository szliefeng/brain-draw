import 'package:bestBrain/model/logic/game_next_level_coin_logic.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameNextLevelCoinModel with ChangeNotifier {
  BuildContext context;

  GameNextLevelCoinLogic logic;

  PlayerModel playerModel;

  int coin = 5;

  int scale = 2;

  bool showAdButton = true;

  GameNextLevelCoinModel() {
    logic = GameNextLevelCoinLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);

      await logic.getScale();
      logic.rewardCoin();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
