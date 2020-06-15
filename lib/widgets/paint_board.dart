import 'package:flutter/material.dart';

import 'package:flutter/rendering.dart';
import 'package:flutterhappydemo/model/provider/paint_board_model.dart';
import 'package:provider/provider.dart';

class PaintBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      child: Consumer<PaintBoardModel>(
        builder: (context, model, child) => IgnorePointer(
          ignoring: model.lock,
          child: Listener(
            onPointerDown: model.onPointerDown,
            onPointerMove: model.onPointerMove,
            onPointerUp: model.onPointerUp,
            onPointerCancel: model.onPointerCancel,
            child: RepaintBoundary(
              child: CustomPaint(
                painter: _Painter(model),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Painter extends CustomPainter {
  final PaintBoardModel model;

  _Painter(this.model);

  @override
  void paint(Canvas canvas, Size size) {
    model.onDraw(canvas, size);
  }

  @override
  bool shouldRepaint(_Painter oldDelegate) {
    return true;
  }
}
