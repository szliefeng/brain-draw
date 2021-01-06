import 'package:flutter/material.dart';


const double strokeWidth = 24;


class ErasePainterModel with ChangeNotifier {
  Path _path = Path();

  Path get path => _path;

  void onPointDown(Offset offset) {
    _path.moveTo(offset.dx, offset.dy);
    notifyListeners();
  }

  void onPointMove(Offset offset) {
    _path.lineTo(offset.dx, offset.dy);
    notifyListeners();
  }

  void onPointUp() async {
    _path.reset();
    notifyListeners();
  }

  void onPointCancel() async {
    _path.reset();
    notifyListeners();
  }
}
