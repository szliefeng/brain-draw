import 'package:flutter/material.dart';

const double strokeWidth = 52;

abstract class ErasePaintListener{
  void onPointDown(Offset offset);
  void onPointMove(Offset offset);
  void onPointUp(Offset offset);
  void onPointCancel(Offset offset);
  void reset();
}

class ErasePainterModel with ChangeNotifier {
  static final GlobalKey paintKey = GlobalKey();

  Path _path = Path();

  Path get path => _path;
  
  bool _isPainting = false;
  
  bool get isPainting => _isPainting;

  int _device;

  Offset _paintOffset = Offset.zero;

  List<ErasePaintListener> _listenerList = [];

  void addErasePaintListener(ErasePaintListener listener){
    _listenerList.add(listener);
  }

  void removeErasePaintListener(ErasePaintListener listener){
    if(_listenerList.contains(listener)) _listenerList.remove(listener);
  }

  void setPaintOffset(Offset offset){
    _paintOffset = offset;
  }

  void onPointDown(PointerDownEvent event) {
    if (this._device != null) return;

    this._device = event.device;

    _isPainting = true;
    
    final offset = event.localPosition + _paintOffset;
    _path.moveTo(offset.dx, offset.dy);

    _listenerList.forEach((listener) => listener.onPointDown(offset));

    notifyListeners();
  }

  void onPointMove(PointerMoveEvent event) {
    if (event.device != _device) return;
    _isPainting = true;

    final offset = event.localPosition + _paintOffset;
    _path.lineTo(offset.dx, offset.dy);

    _listenerList.forEach((listener) => listener.onPointMove(offset));

    notifyListeners();
  }

  void onPointUp(PointerUpEvent event) async {
    if (event.device != _device) return;

    final offset = event.localPosition + _paintOffset;
    _path.lineTo(offset.dx, offset.dy);

    _listenerList.forEach((listener) => listener.onPointUp(offset));

    _isPainting = false;
    _device = null;

    notifyListeners();
  }

  void onPointCancel(PointerCancelEvent event) async {
    if (event.device != _device) return;

    final offset = event.localPosition + _paintOffset;
    _path.lineTo(offset.dx, offset.dy);

    _listenerList.forEach((listener) => listener.onPointCancel(offset));

    _isPainting = false;
    _device = null;

    notifyListeners();
  }

  void reset() {
    if(this._device != null) return;

    _listenerList.forEach((listener) => listener.reset());

    _path.reset();
    notifyListeners();
  }
}
