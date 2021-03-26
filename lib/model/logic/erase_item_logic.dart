import 'dart:async';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/utils/erase_pixels_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/material.dart';
import 'package:image/image.dart' as img;
import 'package:tuple/tuple.dart';
import 'dart:ui';
import 'dart:ui' as ui;
import 'package:vector_math/vector_math_64.dart' hide Colors;

class EraseItemLogic implements ErasePaintListener {
  EraseItemModel _model;

  List<List<int>> _pixes;

  Offset _curOffset;

  int _id;

  EraseItemLogic(this._model);

  Matrix4 _invertMatrix4 = Matrix4.identity();

  Future loadImage() async {
    _model.image = await ImageUtils.getImageAsset(_model.eraseItem.animationEffect);
  }

  Future getPixels() async {
    if (_model.eraseItem.eraseType == EraseType.Unrelated) return;

    var size = GameModel.gameEffectKey.currentContext.size;
    var byteData = await _model.image.toByteData(format: ui.ImageByteFormat.png);

    var completer = Completer();

    /// 通过isolate去拿像素数据 避免卡顿
    _id = ErasePixelsHelper.instance.send(size, byteData, (pixels) {
      _pixes = pixels;
      completer.complete();
    });

    return completer.future;
  }

  void updateMatrix(Matrix4 matrix4) {
    var copyMatrix = Matrix4.copy(matrix4);
    copyMatrix.invert();
    _invertMatrix4 = copyMatrix;
  }

  void initAnimController(AnimationController controller) {
    controller.addListener(() {
      // 动画刷新的时候  手指处于按下的状态
      if (_curOffset != null) {
        // 根据当前位置  和  手指位置  计算出 在本地坐标中的位置 然后添加到move中去
        onPointMove(_curOffset);
      }
    });
  }

  @override
  void onPointDown(Offset offset) {
    Vector3 localPoint = _invertMatrix4 * Vector3(offset.dx, offset.dy, 0);

    _model.path.moveTo(localPoint.x, localPoint.y);

    _curOffset = offset;
    _model.refresh();
  }

  @override
  void onPointMove(Offset offset) {
    Vector3 localPoint = _invertMatrix4 * Vector3(offset.dx, offset.dy, 0);

    _model.path.lineTo(localPoint.x, localPoint.y);

    _curOffset = offset;
    _model.refresh();
  }

  @override
  void onPointUp(Offset offset) async {
    Vector3 localPoint = _invertMatrix4 * Vector3(offset.dx, offset.dy, 0);

    _model.path.lineTo(localPoint.x, localPoint.y);

    _curOffset = null;
    _model.refresh();
  }

  @override
  void onPointCancel(Offset offset) async {
    Vector3 localPoint = _invertMatrix4 * Vector3(offset.dx, offset.dy, 0);

    _model.path.lineTo(localPoint.x, localPoint.y);

    _curOffset = null;
    _model.refresh();
  }

  @override
  void reset() {
    _model.path.reset();
    _curOffset = null;
    _model.refresh();
  }

  /// 获得填充数据  第一个参数是 填充正常的  第二个参数是一共有多少需要填充
  Future<Tuple2> getRatio() async {
    if (_pixes == null) return null;

    var image = await getEraseImage();
    var draw = await ImageUtils.getPixes(image);

    var originRow;
    var drawRow;
    var originPixes;
    var drawPixes;

    int correctCount = 0;
    int correctAllCount = 0;

    for (int i = 0; i < _pixes.length; i++) {
      originRow = _pixes[i];
      drawRow = draw[i];
      for (int j = 0; j < originRow.length; j++) {
        originPixes = originRow[j];
        drawPixes = drawRow[j];

        //表示正确区域中的像素点计算
        if (originPixes != 0) {
          correctAllCount++;
          if (drawPixes != 0) {
            correctCount++;
          }
        }
      }
    }
    return Tuple2(correctCount, correctAllCount);
  }

  Future<img.Image> getEraseImage() async {
    final paint = Paint()
      ..color = Colors.black
      ..isAntiAlias = true
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    RenderBox object = GameModel.gameEffectKey.currentContext.findRenderObject();
    var offset = object.localToGlobal(Offset.zero);
    var drawSize = object.size;

    ui.PictureRecorder recorder = ui.PictureRecorder();
    Canvas canvas = Canvas(recorder);
    canvas.transform(Matrix4.translationValues(0, -offset.dy, 0).storage);
    canvas.clipRect(Rect.fromLTWH(offset.dx, offset.dy, drawSize.width, drawSize.height));
    canvas.drawPath(_model.path, paint);

    var picture = recorder.endRecording();
    var image = await picture.toImage(drawSize.width.toInt(), drawSize.height.toInt());
    picture?.dispose();
    picture = null;

    var byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final uint8list = byteData.buffer.asUint8List();
    var decodePng = img.decodePng(uint8list);

    // ImageUtils.saveImage(image);

    return decodePng;
  }

  void dispose() {
    ErasePixelsHelper.instance.removeListener(_id);
  }
}
