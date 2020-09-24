import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/logic/home_detective_logic.dart';
import 'package:flutter/material.dart';

class HomeDetectiveModel with ChangeNotifier {
  BuildContext context;

  HomeDetectiveLogic logic;

  int customsPass;

  GameDetectiveBean gameDetectiveBean;

  int passCustomsPass;

  bool showGo = true;

  HomeDetectiveModel() {
    logic = HomeDetectiveLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      await logic.getData();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}
