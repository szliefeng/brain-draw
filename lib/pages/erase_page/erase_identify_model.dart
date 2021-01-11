import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/material.dart';

import 'package:image/image.dart' as img;
import 'dart:ui' as ui;

import 'package:tuple/tuple.dart';

class EraseIdentifyModel with ChangeNotifier {
  GameModel _gameModel;

  ErasePainterModel _paintModel;

  void setErasePainterModel(ErasePainterModel painterModel) {
    this._paintModel = painterModel;
    notifyListeners();
  }

  void setEraseGameModel(GameModel gameModel) {
    this._gameModel = gameModel;
    notifyListeners();
  }

  ///判断验证
  Future<bool> getIdentifyPixes() async {
    if (_gameModel.eraseBean.originPixes == null) {
      return false;
    }

    var image = await getEraseImage();

    final size = GameModel.gameEffectKey.currentContext.size;

    var drawPixes = await ImageUtils.getPixes(image);
    var ratio = await _getRatio(_gameModel.eraseBean.originPixes, drawPixes,
        RectScope.toRect(_gameModel.eraseBean.scope * (size.width / GameHelper.materialWidth)));
    debugPrint('ratio --> $ratio');

    return ratio.item1 > 0.8 && (ratio.item2 < 0.3 || ratio.item2.isNaN);
  }

  ///获取画的图片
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
    canvas.drawPath(_paintModel.path, paint);

    var picture = recorder.endRecording();
    var image = await picture.toImage(drawSize.width.toInt(), drawSize.height.toInt());
    picture?.dispose();
    picture = null;

    var byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final uint8list = byteData.buffer.asUint8List();
    var decodePng = img.decodePng(uint8list);

    ImageUtils.saveImageBytes(uint8list);

    return decodePng;
  }

  ///获取原素材的有效像素点
  Future getEraseEffectivePixes() async {
    var image = await ImageUtils.decodeAssetImage(_gameModel.eraseBean.maskImage);
    var size = GameModel.gameEffectKey.currentContext.size;
    var resize = img.copyResize(image, width: size.width.toInt(), height: size.height.toInt());
    _gameModel.eraseBean.originPixes = await ImageUtils.getPixes(resize);
  }

  ///获取比例
  Future<Tuple2<double, double>> _getRatio(List<List<int>> origin, List<List<int>> draw, Rect rect) async {
    assert(origin.length == draw.length);

    var originRow;
    var drawRow;
    var originPixes;
    var drawPixes;

    int correctCount = 0;
    int correctAllCount = 0;

    int failCount = 0;
    int failAllCount = 0;

    for (int i = 0; i < origin.length; i++) {
      originRow = origin[i];
      drawRow = draw[i];
      for (int j = 0; j < originRow.length; j++) {
        originPixes = originRow[j];
        drawPixes = drawRow[j];

        if (i >= rect.top && i <= (rect.top + rect.height) && j >= rect.left && j <= (rect.left + rect.width)) {
          //表示正确区域中的像素点计算
          if (originPixes != 0) {
            correctAllCount++;
            if (drawPixes != 0) {
              correctCount++;
            }
          }
        } else {
          //表示错误区域中的像素点计算
          if (originPixes != 0) {
            failAllCount++;
            if (drawPixes != 0) {
              failCount++;
            }
          }
        }
      }
    }
    return Tuple2(correctCount.toDouble() / correctAllCount, failCount.toDouble() / failAllCount);
  }
}
