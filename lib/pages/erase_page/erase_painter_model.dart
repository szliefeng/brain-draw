import 'package:flutter/material.dart';

const double strokeWidth = 52;

class ErasePainterModel with ChangeNotifier {
  static final GlobalKey paintKey = GlobalKey();

  Path _path = Path();

  Path get path => _path;
  
  bool _isPainting = false;
  
  bool get isPainting => _isPainting;

  int _device;

  Offset _paintOffset = Offset.zero;

  void setPaintOffset(Offset offset){
    _paintOffset = offset;
  }

  void onPointDown(PointerDownEvent event) {
    if (this._device != null) return;

    this._device = event.device;

    _isPainting = true;
    
    final offset = event.localPosition + _paintOffset;
    _path.moveTo(offset.dx, offset.dy);
    notifyListeners();
  }

  void onPointMove(PointerMoveEvent event) {
    if (event.device != _device) return;
    _isPainting = true;

    final offset = event.localPosition + _paintOffset;
    _path.lineTo(offset.dx, offset.dy);
    notifyListeners();
  }

  void onPointUp(PointerUpEvent event) async {
    if (event.device != _device) return;

    final offset = event.localPosition + _paintOffset;
    _path.lineTo(offset.dx, offset.dy);

    _isPainting = false;
    _device = null;

    notifyListeners();
  }

  void onPointCancel(PointerCancelEvent event) async {
    if (event.device != _device) return;

    final offset = event.localPosition + _paintOffset;
    _path.lineTo(offset.dx, offset.dy);

    _isPainting = false;
    _device = null;

    notifyListeners();
  }

  void reset() {
    if(this._device != null) return;

    _path.reset();
    notifyListeners();
  }
}
