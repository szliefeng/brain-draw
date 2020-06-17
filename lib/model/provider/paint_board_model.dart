import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/material.dart';

import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:bestBrain/model/bean/paint_board_data.dart';

abstract class PaintBoardListener {
  void onDetectImage(int paintIndex);
}

class PaintBoardModel with ChangeNotifier {
  Paint _paint;

  double _strokeWidth = 3;

  set strokeWidth(double t) {
    _strokeWidth = t;
    _paint..strokeWidth = _strokeWidth;
    notifyListeners();
  }

  Color _color = Colors.black;

  set color(Color color) {
    _color = color;
    _paint..color = _color;
    notifyListeners();
  }

  ui.Picture _picture;
  Path _path;
  Offset _lastOffset;

  ///表示当前画画的中心点
  Offset get centerOffset => Offset((_maxX - _minX) / 2 + _minX, (_maxY - _minY) / 2 + _minY);

  List<PaintBoardData> _dataList = [];
  List<PointData> _pointList = [];

  //有效区域
  double _minX = -1, _minY = -1, _maxX = -1, _maxY = -1;

  int _downTime = DateTime.now().millisecondsSinceEpoch;

  Timer _timer;

  ///画板的size
  Size _size;

  Size get size => _size;

  PaintBoardListener listener;

  int _device;

  bool _lock = false;

  bool get lock => _lock;

  set lock(bool b) {
    if (b) {
      _device = null;
    }
    _lock = b;
    notifyListeners();
  }

  GameProfileBean _gameProfile;

  set gameProfile(GameProfileBean bean) {
    this._gameProfile = bean;
  }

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
    var portImage = await ImageUtils.getImageAsset(R.assetsImagesGameViewportBg);

    _bgImage = await ImageUtils.imageResize(portImage, _size.width.toInt());
    notifyListeners();
  }

  ui.Image _bgImage;

  void onDraw(Canvas canvas, Size size) {
    _size = size;

    if (_bgImage != null) {
      canvas.drawImage(_bgImage, Offset.zero, _paint);
    }

    _paint.blendMode = BlendMode.srcATop;

    if (_picture != null) {
      canvas.drawPicture(_picture);
    }
    canvas.drawPath(_path, _paint);

    //画出当前的画框出来
    if (_gameProfile != null) {
      var scope = GameHelper.conversionRect(_gameProfile.rectScope, _size);
      canvas.drawRect(
          Rect.fromLTWH(scope.left, scope.top, scope.width, scope.height),
          Paint()
            ..color = Colors.blue
            ..style = PaintingStyle.stroke);
    }
    //画出当前画的范围
    canvas.drawRect(
        Rect.fromLTRB(_minX, _minY, _maxX, _maxY),
        Paint()
          ..color = Colors.red
          ..style = PaintingStyle.stroke);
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

    _path.quadraticBezierTo(_lastOffset.dx, _lastOffset.dy, (offset.dx + _lastOffset.dx) / 2,
        (offset.dy + _lastOffset.dy) / 2);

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
    canvas.drawPath(_path, _paint);

    _picture?.dispose();
    _picture = null;

    _picture = recorder.endRecording();

    _dataList
        .add(PaintBoardData.draw(color: _color.value, width: _strokeWidth, pointList: _pointList));

    notifyListeners();

    _device = null;

    //没有移动不猜
    if (_pointList.length == 1) return;

    //第一笔立即猜，之后的延时400，400内再次开始画，则取消上一次延时
    if (_dataList.length == 1) {
      _detectImage();
    } else {
      _timer?.cancel();
      _timer = Timer(Duration(milliseconds: 400), () => _detectImage());
    }
  }

  void clear() {
    _resetValidRect();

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

  //保存的图 500x500
  Future<ui.Image> getSaveImage() async {
    //把点的数据缩放到500x500，然后缩放画布，输出500x500的image
    int outputImageSize = 500;
    int imageSize = 500;
    double strokeWidth = 10;

    Path path = _getPath(imageSize, strokeWidth);

    Paint paint = Paint()
      ..color = Colors.black
      ..isAntiAlias = true
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    canvas.scale(outputImageSize / imageSize);
    canvas.drawColor(Colors.white, BlendMode.color);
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

          path.quadraticBezierTo(lastOffset.dx, lastOffset.dy, (offset.dx + lastOffset.dx) / 2,
              (offset.dy + lastOffset.dy) / 2);
          lastOffset = offset;
        });
      }
    });

    return path;
  }

  Data getData(BuildContext context, {String name, int createTime}) {
    //缩放到1000x1000上的点
    int imageSize = 1000;
    double strokeWidth = 10;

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

    final List<PaintBoardData> tempList = List.from(_dataList);

    List<PaintBoardData> resultList = tempList
        .map((data) {
          List<PointData> resultPointList = data.pointList
              .map((pointData) => PointData(convertOffset(pointData.offset), pointData.time))
              .toList()
              .cast();

          return PaintBoardData(
              type: data.type, color: data.color, width: strokeWidth, pointList: resultPointList);
        })
        .toList()
        .cast();

    Locale locale = Localizations.localeOf(context);
    return Data(
        target: name,
        count: _dataList.length,
        createTime: createTime,
        locale: locale.toString(),
        dataList: resultList);
  }

  @override
  void dispose() {
    _picture?.dispose();
    _picture = null;

    _timer?.cancel();
    super.dispose();
  }
}
