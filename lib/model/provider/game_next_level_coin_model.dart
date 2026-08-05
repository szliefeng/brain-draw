import 'package:bestBrain/model/logic/game_next_level_coin_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameNextLevelCoinModel with ChangeNotifier {
  BuildContext? context;

late   GameNextLevelCoinLogic logic;

late   PlayerModel playerModel;

late   AdMobModel adMobModel;

  int coin = 5;

  int scale = 1;

  bool showAdButton = true;

  final bool isNewLevel;

  GameNextLevelCoinModel(this.isNewLevel) {
    logic = GameNextLevelCoinLogic(this);

    coin = isNewLevel ? 5 : 2;
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);
      this.adMobModel = Provider.of<AdMobModel>(context, listen: false);

      logic.getShowAdButton();
      await logic.getScale();
      logic.rewardCoin();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
