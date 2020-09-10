import 'package:bestBrain/model/logic/color_paint_board_logic.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

class ColorPaintBoardModel with ChangeNotifier{

  BuildContext context;
  ColorPaintBoardLogic logic;

  bool lock = false;

  bool erase = false;

  ui.Picture previousPicture;

  //是否有操作过
  bool isPainted = false;

  final bool delayDetect;

  ColorPaintBoardModel({this.delayDetect = true}){
    logic = ColorPaintBoardLogic(this);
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