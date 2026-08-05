import 'package:bestBrain/model/bean/brush_bean.dart';
import 'package:bestBrain/model/logic/game_pen_logic.dart';
import 'package:flutter/material.dart';

class GamePenModel with ChangeNotifier {
  BuildContext? context;

late   GamePenLogic logic;

late   BrushBean brushBean;

late   Offset offset;

  bool show = false;

  bool eraseMode = false;

  GamePenModel() {
    logic = GamePenLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      await logic.getBrush();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
