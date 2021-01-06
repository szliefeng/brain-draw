import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/material.dart';

import 'package:image/image.dart' as img;
import 'dart:ui' as ui;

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
    if (_gameModel.gameProfile.originPixes == null) {
      return false;
    }

    var image = await getEraseImage();

    var drawPixes = await ImageUtils.getPixes(image, rect: RectScope.toRect(_gameModel.gameProfile.rectScope));
    var ratio = await _getRatio(_gameModel.gameProfile.originPixes, drawPixes);
    debugPrint('ratio --> $ratio');
    return ratio > 0.8;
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

    RenderBox object = _gameModel.gameEffectKey.currentContext.findRenderObject();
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
    var image = await ImageUtils.decodeAssetImage(_gameModel.gameProfile.tipAnswer);
    var size = _gameModel.gameEffectKey.currentContext.size;
    var resize = img.copyResize(image, width: size.width.toInt(), height: size.height.toInt());
    _gameModel.gameProfile.originPixes =
        await ImageUtils.getPixes(resize, rect: RectScope.toRect(_gameModel.gameProfile.rectScope));
  }

  ///获取比例
  Future<double> _getRatio(List<List<int>> origin, List<List<int>> draw) async {
    assert(origin.length == draw.length);

    var originRow;
    var drawRow;
    var originPixes;
    var drawPixes;
    int count = 0;
    int allCount = 0;

    for (int i = 0; i < origin.length; i++) {
      originRow = origin[i];
      drawRow = draw[i];
      for (int j = 0; j < originRow.length; j++) {
        originPixes = originRow[j];
        drawPixes = drawRow[j];
        if (originPixes != 0) {
          allCount++;
          if (drawPixes != 0) {
            count++;
          }
        }
      }
    }

    return count.toDouble() / allCount;
  }
}
