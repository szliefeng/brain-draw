import 'package:flutter/material.dart';

import 'package:flutter/rendering.dart';
import 'package:flutterhappydemo/model/logic/paint_board_logic.dart';
import 'package:flutterhappydemo/model/provider/paint_board_model.dart';
import 'package:provider/provider.dart';

class PaintBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<PaintBoardModel>(context, listen: false).setContext(context);

    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Consumer<PaintBoardModel>(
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
      ),
    );
  }
}

class _Painter extends CustomPainter {
  final PaintBoardLogic logic;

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
