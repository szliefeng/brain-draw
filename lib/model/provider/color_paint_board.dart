import 'package:bestBrain/model/logic/color_paint_board_logic.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:flutter/material.dart';
import 'dart:ui' as ui;

import 'package:provider/provider.dart';

class ColorPaintBoardModel with ChangeNotifier{

  BuildContext? context;
late   ColorPaintBoardLogic logic;

late   GamePenModel gamePenModel;

  bool lock = false;

  bool erase = false;

late   ui.Picture? previousPicture;

  final bool delayDetect;


  ColorPaintBoardModel({this.delayDetect = true}){
    logic = ColorPaintBoardLogic(this);
  }

  void setContext(BuildContext context){
    if(this.context == null){
      this.context = context;
      gamePenModel = Provider.of<GamePenModel>(context, listen: false);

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