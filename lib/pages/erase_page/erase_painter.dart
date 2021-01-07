import 'dart:ui' as ui;

import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supercharged/supercharged.dart';

class ErasePaint extends StatefulWidget {
  @override
  _ErasePaintState createState() => _ErasePaintState();
}

class _ErasePaintState extends State<ErasePaint> {
  Rect _drawRect;

  GameModel _gameModel;

  GamePenModel _penModel;

  @override
  void initState() {
    super.initState();
    _gameModel = Provider.of<GameModel>(context, listen: false);
    _penModel = Provider.of<GamePenModel>(context, listen: false);

    _penModel.logic.eraseMode();

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<EraseIdentifyModel>(context, listen: false).getEraseEffectivePixes();

      Future.delayed(250.milliseconds, () {
        setState(() {
          RenderBox box = _gameModel.gameEffectKey.currentContext.findRenderObject();
          var offset = box.localToGlobal(Offset.zero);
          _drawRect = Rect.fromLTWH(offset.dx, offset.dy, box.size.width, box.size.height);
        });
      });
    });
  }

  _gameSuccess() {
    // _gameModel.gameStatus = GameStatus.correct;
    // _gameModel.successLevelDotEvent();
    // _gameModel.normalLevelModel.answerCorrect();
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ErasePainterModel>(context, listen: false);
    final identifyModel = Provider.of<EraseIdentifyModel>(context, listen: false);

    return FutureBuilder<ui.Image>(
      future: ImageUtils.getImageAsset(_gameModel.gameProfile.tipAnswer),
      initialData: null,
      builder: (context, snap) => Visibility(
        visible: snap.data != null,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Listener(
              onPointerDown: (event) {
                model.onPointDown(event.localPosition);
                _penModel.logic.updateOffset(event.localPosition);
              },
              onPointerMove: (event) {
                model.onPointMove(event.localPosition);
                _penModel.logic.updateOffset(event.localPosition);
              },
              onPointerUp: (event) async {
                if (await identifyModel.getIdentifyPixes()) {
                  //过关
                  _gameSuccess();
                  return;
                }
                model.onPointUp();
              },
              onPointerCancel: (event) async {
                if (await identifyModel.getIdentifyPixes()) {
                  //过关
                  _gameSuccess();
                  return;
                }
                model.onPointCancel();
              },
              child: RepaintBoundary(
                child: Selector<GameModel, bool>(
                  builder: (_, isCorrect, child) => CustomPaint(
                    painter: _ErasePainter(image: snap.data, drawRect: _drawRect, model: model, isCorrect: isCorrect),
                  ),
                  selector: (_, model) => model.baseDraw?.isCorrect,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ErasePainter extends CustomPainter {
  _ErasePainter({this.image, this.drawRect, this.isCorrect, this.model}) : super(repaint: model) {
    _imagePaint = Paint()..isAntiAlias = true;
    _erasePaint = Paint()
      ..isAntiAlias = true
      ..color = Colors.transparent
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = strokeWidth
      ..blendMode = BlendMode.src;
  }

  final ui.Image image;

  final ErasePainterModel model;

  final Rect drawRect;

  final bool isCorrect;

  ///需要被擦除的图片的paint
  Paint _imagePaint;

  ///橡皮擦的paint
  Paint _erasePaint;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(null, Paint());

    if (image != null && drawRect != null && !isCorrect) {
      canvas.drawImageRect(
          image, Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()), drawRect, _imagePaint);
    }

    //画线
    canvas.drawPath(model.path, _erasePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ErasePainter oldDelegate) {
    return oldDelegate.model.path != model.path || oldDelegate.image != image || oldDelegate.isCorrect != isCorrect;
  }
}
