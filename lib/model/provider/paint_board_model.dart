import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import 'package:bestBrain/model/bean/paint_board_data.dart';
import 'package:bestBrain/model/provider/game_model.dart';
import 'package:bestBrain/utils/game_helper.dart';

abstract class PaintBoardListener {
  void onDetectImage(int paintIndex);
}

class PaintBoardModel with ChangeNotifier {
  Paint _paint;
  double _strokeWidth = 6;
  Color _color = Colors.black;

  ///答案提示框的画笔
  Paint _rangeBoxPaint;

  ///范围框描边的画笔
  Paint _rangeBoxStrokePaint;

  ///画线画笔
  Paint _strokePaint;

  Paint _answerPaint;

  ui.Picture _picture;
  Path _path;
  Offset _lastOffset = Offset.zero;

  List<PaintBoardData> _dataList = [];
  List<PointData> _pointList = [];

  //有效区域
  double _minX = -1, _minY = -1, _maxX = -1, _maxY = -1;

  int _downTime = DateTime.now().millisecondsSinceEpoch;

  Timer _timer;

  ///画板的size
  Size _size;

  PaintBoardListener listener;

  int _device;

  bool _lock = false;

  final GlobalKey paintKey = GlobalKey();

  GameModel _gameModel;

  PaintBoardModel() {
    _init();
  }

  void _init() async {
    _paint = Paint()
      ..isAntiAlias = true
      ..color = _color
      ..strokeWidth = _strokeWidth
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _path = Path();

    _strokePaint = Paint()
      ..isAntiAlias = true
      ..color = Colors.black
      ..strokeWidth = _strokeWidth + 4
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _rangeBoxPaint = Paint()
      ..isAntiAlias = true
      ..strokeWidth = 8
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _rangeBoxStrokePaint = Paint()
      ..isAntiAlias = true
      ..color = Colors.black
      ..strokeWidth = 12
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    _answerPaint = Paint()
      ..isAntiAlias = true
      ..color = Color(0xccffffff);
  }

  void onDraw(Canvas canvas, Size size) {
    _size = size;

    //第一次提示时画出当前的画框出来
    _drawRange(canvas);

    //显示第二次提示的画的结果,当在第一关的时候直接显示。
    _drawAnswer(canvas);

    if (_picture != null) {
      canvas.drawPicture(_picture);
    }
    _drawPath(canvas);
  }

  void _drawPath(ui.Canvas canvas) {
    canvas.drawPath(_path, _strokePaint);
    canvas.drawPath(_path, _paint);
  }

  void _drawRange(ui.Canvas canvas) {
    if (_gameModel?.gameProfile != null && _gameModel?.hintCount == 0) {
      var gameSize = _gameModel.gameEffectKey.currentContext.size;
      var conversionRect = GameHelper.conversionRect(_gameModel.gameProfile.rectScope, gameSize);
      var offsetRect = GameHelper.globalKeyOffsetRect(_gameModel.gameEffectKey, paintKey, conversionRect);

      var textWidth = _gameModel.gameProfile.answer[0].length * 12.0;

      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(offsetRect.left + offsetRect.width / 2 - textWidth / 2 - 2, offsetRect.top - 28 - 2, textWidth + 4, 30 + 4.0),
              Radius.circular(5)),
          Paint()
            ..style = PaintingStyle.fill
            ..color = Colors.black);

      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(offsetRect.left + offsetRect.width / 2 - textWidth / 2, offsetRect.top - 28, textWidth, 30),
              Radius.circular(5)),
          Paint()
            ..style = PaintingStyle.fill
            ..color = _gameModel.gameProfile.drawColor);
      canvas.drawParagraph(
          _gameModel.paragraph, Offset(offsetRect.left + offsetRect.width / 2 - textWidth / 2, offsetRect.top - 28));

      var matrix4 = Matrix4.identity();
      matrix4.translate(offsetRect.left, offsetRect.top);
      matrix4.scale(offsetRect.width / 520, offsetRect.height / 520);
      var transform = _gameModel.rangeBoxPath.transform(matrix4.storage);
      canvas.drawPath(transform, _rangeBoxStrokePaint);
      canvas.drawPath(transform, _rangeBoxPaint..color = _gameModel.gameProfile.drawColor);
    }
  }

  ///TODO 当前版本去除这个提示,只在第一关的时候显示
  void _drawAnswer(ui.Canvas canvas) {
    if (_gameModel?.tipAnswerImage != null &&
        _gameModel?.gameStatus != GameStatus.correct &&
        _gameModel?.customsPass == 0) {
      var gameSize = _gameModel.gameEffectKey.currentContext.size;
      var conversionRect = GameHelper.conversionRect(_gameModel.gameProfile.rectScope, gameSize);
      var offsetRect = GameHelper.globalKeyOffsetRect(_gameModel.gameEffectKey, paintKey, conversionRect);
      Rect dstRect;
      if (offsetRect.width > offsetRect.height) {
        dstRect = Rect.fromLTWH(offsetRect.left + (offsetRect.width - offsetRect.height) / 2, offsetRect.top,
            offsetRect.height, offsetRect.height);
      } else {
        dstRect = Rect.fromLTWH(offsetRect.left, offsetRect.top + (offsetRect.height - offsetRect.width) / 2,
            offsetRect.width, offsetRect.width);
      }
      canvas.drawImageRect(
          _gameModel.tipAnswerImage,
          Rect.fromLTWH(0, 0, _gameModel.tipAnswerImage.width.toDouble(), _gameModel.tipAnswerImage.height.toDouble()),
          Rect.fromLTWH(dstRect.left, dstRect.top, dstRect.width, dstRect.height),
          _answerPaint);
    }
  }

  void onPointerDown(PointerDownEvent event) {
    //限制为只能第一个设备输入
    if (this._device != null) return;

    if (_lock) return;

    this._device = event.device;

    Offset offset = event.localPosition;

    _timer?.cancel();

    _pointList = [];

    _downTime = DateTime.now().millisecondsSinceEpoch;

    _lastOffset = offset;

    _path.reset();
    _path.moveTo(offset.dx, offset.dy);

    _pointList.add(PointData(offset, _getOffsetTime()));

    notifyListeners();
  }

  void onPointerMove(PointerMoveEvent event) {
    //限制为只能第一个设备输入
    if (event.device != _device) return;

    if (_lock) return;

    Offset offset = event.localPosition;

    _getValidRect(offset);

    //贝塞尔曲线使得更平滑
    _path.quadraticBezierTo(
        _lastOffset.dx, _lastOffset.dy, (offset.dx + _lastOffset.dx) / 2, (offset.dy + _lastOffset.dy) / 2);

    _lastOffset = offset;

    _pointList.add(PointData(offset, _getOffsetTime()));

    notifyListeners();
  }

  void onPointerUp(PointerUpEvent event) {
    //限制为只能第一个设备输入
    if (event.device != _device) return;

    if (_lock) return;

    if (_pointList == null) return;

    _cancel();
  }

  void onPointerCancel(PointerCancelEvent event) {
    //限制为只能第一个设备输入
    if (event.device != _device) return;

    _cancel();
  }

  void _cancel() {
    if (_device == null) return;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);

    if (_picture != null) canvas.drawPicture(_picture);

    _drawPath(canvas);

    _picture?.dispose();
    _picture = null;

    _picture = recorder.endRecording();

    _dataList.add(PaintBoardData.draw(color: _color.value, width: _strokeWidth, pointList: _pointList));

    notifyListeners();

    _device = null;

    //没有移动不猜
    if (_pointList.length == 1) return;

    //延时400，400内再次开始画，则取消上一次延时
    _timer?.cancel();
    _timer = Timer(Duration(milliseconds: 600), () => _detectImage());
  }

  void clear() {
    _resetValidRect();

    _pointList.clear();

    _dataList.clear();
    _dataList = [];

    _picture?.dispose();
    _picture = null;

    _path.reset();

    _timer?.cancel();

    notifyListeners();
  }

  //与这一笔第一个点的时间间隔
  int _getOffsetTime() => DateTime.now().millisecondsSinceEpoch - _downTime;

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
    if (_size != null && _maxX > _size.width) _maxX = _size.width;
    if (_size != null && _maxY > _size.height) _maxY = _size.height;
  }

  //重置有效区域
  void _resetValidRect() {
    _minX = -1;
    _minY = -1;
    _maxX = -1;
    _maxY = -1;
  }

  Future _detectImage() async {
    listener?.onDetectImage(_dataList.length);
  }

  //输出识别的图
  Future<ui.Image> getDetectImage() async {
    //把点的数据缩放到200x200，然后缩放画布，输出28x28的image
    int outputImageSize = 28;
    int imageSize = 200;
    double strokeWidth = 10;

    Path path = _getPath(imageSize, strokeWidth);

    Paint paint = Paint()
      ..color = Colors.white
      ..isAntiAlias = true
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    canvas.scale(outputImageSize / imageSize);
    canvas.drawColor(Colors.black, BlendMode.color);
    canvas.drawPath(path, paint);
    var picture = recorder.endRecording();
    ui.Image image = await picture.toImage(outputImageSize, outputImageSize);

    picture?.dispose();
    picture = null;

    return image;
  }

  //把点的数据缩放到指定大小， 返回path，周围留空 线的宽度
  Path _getPath(int imageSize, double strokeWidth) {
    double width = _maxX - _minX;
    double height = _maxY - _minY;
    double maxSize = max(width, height);
    double offsetX = (maxSize - width) / 2;
    double offsetY = (maxSize - height) / 2;
    double scale = (imageSize - 2 * strokeWidth) / maxSize;

    Function convertOffset = (Offset offset) => offset
        .translate(-_minX, -_minY)
        .translate(offsetX, offsetY)
        .scale(scale, scale)
        .translate(strokeWidth, strokeWidth);

    Path path = Path();
    Offset lastOffset;

    final List<PaintBoardData> tempList = List.from(_dataList);

    tempList.forEach((PaintBoardData data) {
      if (data.pointList != null && data.pointList.length > 0) {
        lastOffset = convertOffset(data.pointList[0].offset);
        path.moveTo(lastOffset.dx, lastOffset.dy);

        data.pointList.forEach((PointData pointData) {
          Offset offset = convertOffset(pointData.offset);

          path.quadraticBezierTo(
              lastOffset.dx, lastOffset.dy, (offset.dx + lastOffset.dx) / 2, (offset.dy + lastOffset.dy) / 2);
          lastOffset = offset;
        });
      }
    });

    return path;
  }

  @override
  void dispose() {
    _picture?.dispose();
    _picture = null;

    _timer?.cancel();
    super.dispose();
  }

  set strokeWidth(double t) {
    _strokeWidth = t;
    _paint..strokeWidth = _strokeWidth;
    notifyListeners();
  }

  set color(Color color) {
    _color = color;
    _paint..color = _color;
  }

  Offset get lastOffset => _lastOffset;

  ///表示当前画画的中心点
  Offset get centerOffset => Offset((_maxX - _minX) / 2 + _minX, (_maxY - _minY) / 2 + _minY);

  Size get size => _size;

  bool get lock => _lock;

  int get device => _device;

  set lock(bool b) {
    if (b) {
      _device = null;
    }
    _lock = b;
    notifyListeners();
  }

  set gameModel(GameModel model) {
    this._gameModel = model;
  }
}
