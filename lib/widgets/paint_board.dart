import 'package:bestBrain/widgets/clipper_path.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/provider/paint_board_model.dart';

class PaintBoard extends StatelessWidget {
  final String path =
      "M30.113,11.231 C230.405974,-2.40133149 431.394026,-2.40133149 631.687,11.231 C643.325424,12.2840084 652.473018,21.6389043 653.265,33.298 C664.645667,283.844667 664.645667,534.390667 653.265,784.936 C652.47261,796.594913 643.325233,805.949588 631.687,807.003 C431.394022,820.635208 230.405978,820.635208 30.113,807.003 C18.4747673,805.949588 9.32739015,796.594913 8.535,784.936 C-2.84433333,534.389333 -2.84433333,283.843333 8.535,33.298 C9.32739015,21.6390869 18.4747673,12.2844121 30.113,11.231 Z";

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ClipperPath(path, Size(668, 823)),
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
