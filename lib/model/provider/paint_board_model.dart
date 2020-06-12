import 'package:flutter/material.dart';
import 'package:flutterhappydemo/model/logic/paint_board_logic.dart';

class PaintBoardModel with ChangeNotifier{

  BuildContext context;
  PaintBoardLogic logic;

  bool lock = false;

  PaintBoardModel(){
    logic = PaintBoardLogic(this);
  }

  void setContext(BuildContext context){
    if(this.context == null){
      this.context = context;

      logic.init();
    }
  }

  void refresh(){
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }

}