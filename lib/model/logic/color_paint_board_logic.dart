import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:flutter/material.dart';

class ColorPaintBoardLogic {
  ColorPaintBoardModel _model;

late   Paint _paint;

  Color _color = Colors.black;
  ui.Picture? _picture;
late   Path _path;
late   Offset _lastOffset;

  double _strokeWidth = 10;
  double _eraseStrokeWidth = 20;

  //有效区域
  double _minX = -1, _minY = -1, _maxX = -1, _maxY = -1;

late   Timer _timer;

  Size? _size;

  //限制画板单指输入
  int? device;

  Color get color => _paint?.color ?? _color;

late   VoidCallback downCallback;

  ColorPaintBoardLogic(this._model);

  void init() {
    _paint = Paint()
      ..isAntiAlias = true
      ..color = _color
      ..strokeWidth = _strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _path = Path();
  }

  void onDraw(Canvas canvas, Size size) {
    if (_size != size) {
      _size = size;
    }

    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), new Paint());

    if (_picture != null) canvas.drawPicture(_picture!);

    if (_model.erase) {
      _paint
        ..blendMode = BlendMode.clear
        ..strokeWidth = _eraseStrokeWidth;
    } else {
      _paint
        ..blendMode = BlendMode.srcOver
        ..strokeWidth = _strokeWidth;
    }

    canvas.drawPath(_path, _paint);

    canvas.restore();
  }

  void onPointerDown(PointerDownEvent event) {
    //限制为只能第一个设备输入
    if (device != null) return;

    if (_model.lock) return;

    device = event.device;

    Offset offset = event.localPosition;
    _getValidRect(offset);

    _timer?.cancel();

    _lastOffset = offset;

    _model.gamePenModel.logic.updateOffset(event.position);

    _path.reset();
    _path.moveTo(offset.dx, offset.dy);
    _path.lineTo(offset.dx, offset.dy);

    downCallback?.call();

    _model.refresh();
  }

  void onPointerMove(PointerMoveEvent event) {
    //限制为只能第一个设备输入
    if (event.device != device) return;

    if (_model.lock) return;

    Offset offset = event.localPosition;
    _getValidRect(offset);

    _path.quadraticBezierTo(_lastOffset.dx, _lastOffset.dy, (offset.dx + _lastOffset.dx) / 2, (offset.dy + _lastOffset.dy) / 2);

    _lastOffset = offset;
    _model.gamePenModel.logic.updateOffset(event.position);

    _model.refresh();
  }

  void onPointerUp(PointerUpEvent event) {
    //限制为只能第一个设备输入
    if (event.device != device) return;

    if (_model.lock) return;

    _cancel();
  }

  void onPointerCancel(PointerCancelEvent event) {
    //限制为只能第一个设备输入
    if (event.device != device) return;

    _cancel();
  }

  void _cancel() {
    if (device == null) return;

    //缓存上一张
    _model.previousPicture?.dispose();
    _model.previousPicture = null;
    _model.previousPicture = _copyPicture(_picture!);

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);

    if (_picture != null) canvas.drawPicture(_picture!);
    canvas.drawPath(_path, _paint);

    _picture?.dispose();
    _picture = null;
    _path.reset();

    _picture = recorder.endRecording();

    _model.refresh();

    device = null;
    _model.gamePenModel.logic.hide();
  }

  ui.Picture _copyPicture(ui.Picture picture) {
    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    if (picture != null) canvas.drawPicture(picture);
    return recorder.endRecording();
  }

  void clear() {
    _resetValidRect();

    _picture?.dispose();
    _picture = null;

    _model.previousPicture?.dispose();
    _model.previousPicture = null;

    _path.reset();

    _timer?.cancel();

    _model.refresh();
  }

  //禁止画
  void lock() {
    _model.lock = true;
    _model.refresh();
  }

  //解锁
  void unlock() {
    _model.lock = false;
    _model.refresh();
  }

  void setColor(Color color) {
    _color = color;
    _paint?.color = color;
    _model.erase = false;

    _model.refresh();

    _model.gamePenModel.logic.brushMode();
  }

  void erase() {
    _model.erase = true;
    _model.refresh();

    _model.gamePenModel.logic.eraseMode();
  }

  void undo() {
    final prev = _model.previousPicture;
    if (prev == null) return;

    _picture?.dispose();
    _picture = _copyPicture(prev);

    _model.previousPicture?.dispose();
    _model.previousPicture = null;

    _model.refresh();
  }

  void clearCache() {
    _model.previousPicture?.dispose();
    _model.previousPicture = null;

    _model.refresh();
  }

  //获取有效区域
  void _getValidRect(Offset offset) {
    if (_minX == -1) {
      _minX = offset.dx;
      _minY = offset.dy;
      _maxX = offset.dx;
      _maxY = offset.dy;
    }

    _minX = min(_minX, offset.dx);
    _minY = min(_minY, offset.dy);
    _maxX = max(_maxX, offset.dx);
    _maxY = max(_maxY, offset.dy);

    if (_minX < 0) _minX = 0;
    if (_minY < 0) _minY = 0;
    if (_size != null && _maxX > _size!.width) _maxX = _size!.width;
    if (_size != null && _maxY > _size!.height) _maxY = _size!.height;
  }

  //重置有效区域
  void _resetValidRect() {
    _minX = -1;
    _minY = -1;
    _maxX = -1;
    _maxY = -1;
  }

  void dispose() {
    _picture?.dispose();
    _picture = null;

    _model.previousPicture?.dispose();
    _model.previousPicture = null;

    _timer?.cancel();
  }
}
