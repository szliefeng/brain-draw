import 'package:bestBrain/model/logic/detective_paint_board_logic.dart';
import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';

class DetectivePaintBoardModel with ChangeNotifier {
  BuildContext? context;

late   DetectivePaintBoardLogic logic;

late   DetectiveModel detectiveModel;

late   ColorPaintBoardModel colorPaintBoardModel;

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

  bool isShowTool = true;
  bool isShowClear = false;

  //是否有操作过
  bool isPainted = false;

  DetectivePaintBoardModel() {
    logic = DetectivePaintBoardLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      detectiveModel = Provider.of<DetectiveModel>(context, listen: false);
      colorPaintBoardModel = Provider.of<ColorPaintBoardModel>(context, listen: false)..logic.downCallback = logic.downCallback;
    }
  }

  void refresh() {
    notifyListeners();
  }
}
