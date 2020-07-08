import 'package:bestBrain/model/bean/paint_board_bean.dart';
import 'package:flutter/cupertino.dart';
import 'dart:math';
import 'dart:ui' as ui;

class BrushHelper {
  static double distanceBetween(Offset point1, Offset point2) {
    return sqrt(pow(point2.dx - point1.dx, 2) + pow(point2.dy - point1.dy, 2));
  }

  static double angleBetween(Offset point1, Offset point2) {
    return atan2(point2.dx - point1.dx, point2.dy - point1.dy);
  }

  static int getRandomInt(double x, double y) {
    var randomInt;
    try {
      var stringX = x.toString();
      var randomX = int.parse(stringX.substring(stringX.length - 2, stringX.length));
      var stringY = y.toString();
      var randomY = int.parse(stringY.substring(stringY.length - 2, stringY.length));
      randomInt = randomX + randomY;
    } catch (e) {
      ///防止有地方会解析错误
      randomInt = 45;
    }
    return randomInt;
  }

  static List<Offset> conversionPointData(List<PointData> list) {
    var offsetList = <Offset>[];
    for (var pointData in list) {
      offsetList.add(pointData.offset);
    }
    return offsetList;
  }
}

class ImageBrush {
  static void draw(Canvas canvas, List<Offset> points, ui.Image image) {
    if (points.length < 2) {
      return;
    }
    Offset lastPoint;
    Offset currentPoint;
    for (int i = 1; i < points.length; i++) {
      lastPoint = points[i - 1];
      currentPoint = points[i];
      var dist = BrushHelper.distanceBetween(lastPoint, currentPoint);
      var angle = BrushHelper.angleBetween(lastPoint, currentPoint);
      for (var i = 0; i < dist; i++) {
        var x = lastPoint.dx + sin(angle) * i;
        var y = lastPoint.dy + cos(angle) * i;
        canvas.save();
        canvas.translate(x, y);
        canvas.scale(0.5, 0.5);
        var randomInt = BrushHelper.getRandomInt(x, y);
        canvas.rotate(pi * 180 / randomInt);
        canvas.drawImage(image, Offset.zero, Paint());
        canvas.restore();
      }
    }
  }
}
