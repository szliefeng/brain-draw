import 'package:flutter/material.dart';

const double strokeWidth = 24;

class ErasePainterModel with ChangeNotifier {
  static final GlobalKey paintKey = GlobalKey();

  Path _path = Path();

  Path get path => _path;
  
  bool _isPainting = false;
  
  bool get isPainting => _isPainting;

  int _device;

  void onPointDown(PointerDownEvent event) {
    if (this._device != null) return;

    this._device = event.device;

    _isPainting = true;
    
    final offset = event.localPosition;
    _path.moveTo(offset.dx, offset.dy);
    notifyListeners();
  }

  void onPointMove(PointerMoveEvent event) {
    if (event.device != _device) return;
    _isPainting = true;

    final offset = event.localPosition;
    _path.lineTo(offset.dx, offset.dy);
    notifyListeners();
  }

  void onPointUp(PointerUpEvent event) async {
    if (event.device != _device) return;

    final offset = event.localPosition;
    _path.lineTo(offset.dx, offset.dy);

    _isPainting = false;
    _device = null;

    notifyListeners();
  }

  void onPointCancel(PointerCancelEvent event) async {
    if (event.device != _device) return;

    final offset = event.localPosition;
    _path.lineTo(offset.dx, offset.dy);

    _isPainting = false;
    _device = null;

    notifyListeners();
  }

  void cancel() {
    _isPainting = false;
    _device = null;
    
    _path.reset();
    notifyListeners();
  }
}
