import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';

class ClipperShapeBorder extends ShapeBorder {
  final Path p;

  final Size originSize;

  final double borderWidth;

  ClipperShapeBorder(String path, this.originSize, {this.borderWidth = 1.0}) : p = parseSvgPathData(path);

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.zero;

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) {
    return Path();
  }

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) {
    var matrix4 = Matrix4.identity();
    matrix4.scale(rect.width / originSize.width, rect.height / originSize.height);
    var transform = p.transform(matrix4.storage);
    return transform;
  }

  @override
  void paint(Canvas canvas, Rect rect, {TextDirection? textDirection}) {
    var matrix4 = Matrix4.identity();
    matrix4.scale(rect.width / originSize.width, rect.height / originSize.height);
    var transform = p.transform(matrix4.storage);

    var paint = Paint()
      ..color = Colors.black
      ..strokeWidth = borderWidth
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(transform, paint);
  }

  @override
  ShapeBorder scale(double t) {
    return this;
  }
}
