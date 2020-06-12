import 'package:flutter/material.dart';
import 'package:flutterhappydemo/model/logic/game_logic.dart';
import 'package:flutterhappydemo/model/provider/paint_board_model.dart';
import 'package:provider/provider.dart';

class GameModel with ChangeNotifier {
  BuildContext context;

  GameLogic logic;

  PaintBoardModel paintBoardModel;

  String text;

  GameModel() {
    logic = GameLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..logic.listener = logic;
      logic.loadTflite();
    }
  }

  void refresh(){
    notifyListeners();
  }
}
