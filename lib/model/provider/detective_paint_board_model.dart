import 'package:bestBrain/model/logic/detective_paint_board_logic.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

class DetectivePaintBoardModel with ChangeNotifier {
  BuildContext context;

  final List<Color> colorList = [
    Colors.black,
    HexColor('#779B4D'),
    HexColor('#BBB8BC'),
    HexColor('#F7E26D'),
    HexColor('#EBA8DB'),
    HexColor('#E1A256'),
    HexColor('#703887'),
    HexColor('#C4514C'),
    HexColor('#2F4581'),
    HexColor('#9A6F4D'),
    HexColor('#8AA7ED'),
    HexColor('#51321D'),
  ];

  DetectivePaintBoardLogic logic;

  DetectivePaintBoardModel() {
    logic = DetectivePaintBoardLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
    }
  }

  void refresh() {
    notifyListeners();
  }
}
