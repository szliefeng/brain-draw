import 'package:bestBrain/model/logic/player_logic.dart';
import 'package:flutter/material.dart';

class PlayerModel with ChangeNotifier {
  BuildContext? context;

late   PlayerLogic logic;

  int light = 0;

  int coin = 0;

  PlayerModel() {
    logic = PlayerLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      await logic.getLight();
      await logic.getCoin();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
