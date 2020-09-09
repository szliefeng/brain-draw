import 'package:bestBrain/model/logic/color_paint_board_logic.dart';
import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ColorPaintBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<ColorPaintBoardModel>(context, listen: false).setContext(context);

    return Consumer<ColorPaintBoardModel>(
      builder: (context, model, child) => IgnorePointer(
        ignoring: model.lock,
        child: Listener(
          onPointerDown: model.logic.onPointerDown,
          onPointerMove: model.logic.onPointerMove,
          onPointerUp: model.logic.onPointerUp,
          onPointerCancel: model.logic.onPointerCancel,
          child: RepaintBoundary(
            child: CustomPaint(
              painter: _Painter(model.logic),
            ),
          ),
        ),
      ),
    );
  }
}

class _Painter extends CustomPainter {
  final ColorPaintBoardLogic logic;

  _Painter(this.logic);

  @override
  void paint(Canvas canvas, Size size) {
    logic.onDraw(canvas, size);
  }

  @override
  bool shouldRepaint(_Painter oldDelegate) {
    return true;
  }
}
