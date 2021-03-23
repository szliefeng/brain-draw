import 'dart:async';

import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/material.dart';

import 'package:image/image.dart' as img;
import 'dart:ui' as ui;

class EraseIdentifyModel with ChangeNotifier {
  BuildContext context;

  GameModel _gameModel;
  ErasePainterModel _paintModel;

  // 原mask图的像素点
  List<List<int>> _correctMaskPixes;
  List<List<int>> _errorMaskPixes;

  bool lock = true;

  Timer _timer;

  Future setContext(BuildContext context, ErasePainterModel painterModel, GameModel gameModel) async {
    if (this.context == null) {
      this.context = context;
      this._gameModel = gameModel;
      this._paintModel = painterModel;

      // 等页面切换动效完成后 再去计算   250 + 30  动效最后好像会卡一帧  多等30ms
      _timer = Timer(const Duration(milliseconds: 280), () async {
        lock = false;
        notifyListeners();

        await _getEraseEffectivePixes();
      });
    }
  }

  ///判断验证
  Future<bool> getIdentifyPixes() async {
    /// 有图片 但是还没有获取到像素数据时  直接false
    if (_gameModel.eraseBean.correctMaskImage != null && _correctMaskPixes == null) return false;
    if (_gameModel.eraseBean.errorMaskImage != null && _errorMaskPixes == null) return false;

    var image = await getEraseImage();
    var drawPixes = await ImageUtils.getPixes(image);

    if (_errorMaskPixes != null) {
      var errorRatio = await _getRatio(_errorMaskPixes, drawPixes);
      debugPrint('错误区域比例：$errorRatio');

      /// 错误区域 超过0.2 false
      if (errorRatio > 0.2) return false;
    }

    if (_correctMaskPixes != null) {
      var correctRatio = await _getRatio(_correctMaskPixes, drawPixes);
      debugPrint('正确区域比例：$correctRatio');

      /// 正确区域 超过0.8 true
      if (correctRatio > 0.8) return true;
    }

    return false;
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

    return decodePng;
  }

  ///获取原素材的有效像素点
  Future _getEraseEffectivePixes() async {
    var loadCorrectMaskPixes = _gameModel.eraseBean.correctMaskImage != null && _correctMaskPixes == null;
    var loadErrorMaskPixes = _gameModel.eraseBean.errorMaskImage != null && _errorMaskPixes == null;

    if (loadCorrectMaskPixes || loadErrorMaskPixes) {
      if (loadCorrectMaskPixes) {
        _correctMaskPixes = await _getPixes(_gameModel.eraseBean.correctMaskImage);
      }

      if (loadErrorMaskPixes) {
        _errorMaskPixes = await _getPixes(_gameModel.eraseBean.errorMaskImage);
      }

      /// 只转换一次
      if (_gameModel.eraseBean.hookScope != null) {
        var size = GameModel.gameEffectKey.currentContext.size;
        final conversionRect = GameHelper.conversionRect(_gameModel.eraseBean.hookScope, size);
        _gameModel.eraseBean.hookScope = GameHelper.standardPosition(GameModel.gameEffectKey, ErasePainterModel.paintKey, conversionRect);
        debugPrint('hookScope --> ${_gameModel.eraseBean.hookScope.toString()}');
      }
    }
  }

  Future<List<List<int>>> _getPixes(String assetsImagePath) async{
    var image = await ImageUtils.decodeAssetImage(assetsImagePath);
    var size = GameModel.gameEffectKey.currentContext.size;
    var resize = img.copyResize(image, width: size.width.toInt(), height: size.height.toInt());
    return await ImageUtils.getPixes(resize);
  }

  ///获取比例
  Future<double> _getRatio(List<List<int>> origin, List<List<int>> draw) async {
    assert(origin.length == draw.length);

    var originRow;
    var drawRow;
    var originPixes;
    var drawPixes;

    int correctCount = 0;
    int correctAllCount = 0;

    for (int i = 0; i < origin.length; i++) {
      originRow = origin[i];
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
    return correctCount.toDouble() / correctAllCount;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
