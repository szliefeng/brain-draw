import 'dart:ui' as ui;

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:bestBrain/pages/erase_page/erase_hook.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';

class EraseSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, int>(
      selector: (_, model) => model.customsPass,
      builder: (_, level, child) => ErasePaint(),
    );
  }
}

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

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        RenderBox box = GameModel.gameEffectKey.currentContext.findRenderObject();
        var offset = box.localToGlobal(Offset.zero);
        _drawRect = Rect.fromLTWH(0, offset.dy, box.size.width, box.size.height);
      });
    });
  }

  _gameSuccess() {
    _gameModel.eraseDrawImpl().answerCorrect();
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ErasePainterModel>(context, listen: false);
    final identifyModel = Provider.of<EraseIdentifyModel>(context, listen: false);

    return FutureBuilder<ui.Image>(
      future: ImageUtils.getImageAsset(_gameModel.eraseBean.maskImage),
      initialData: null,
      builder: (context, snap) => Visibility(
        visible: snap.data != null,
        child: Stack(
          key: ErasePainterModel.paintKey,
          fit: StackFit.expand,
          children: [
            Listener(
              onPointerDown: (event) {
                _penModel.logic.eraseMode();
                identifyModel.getEraseEffectivePixes();

                model.onPointDown(event);
                if (!_gameModel.baseGame.isCorrect) {
                  _penModel.logic.updateOffset(event.localPosition);
                }
              },
              onPointerMove: (event) {
                model.onPointMove(event);
                if (!_gameModel.baseGame.isCorrect) {
                  _penModel.logic.updateOffset(event.localPosition);
                }
              },
              onPointerUp: (event) async {
                _penModel.logic.hide();
                if (await identifyModel.getIdentifyPixes()) {
                  //过关
                  _gameSuccess();
                }
                model.onPointUp(event);
              },
              onPointerCancel: (event) async {
                _penModel.logic.hide();
                if (await identifyModel.getIdentifyPixes()) {
                  //过关
                  _gameSuccess();
                }
                model.onPointCancel(event);
              },
              child: Selector2<GameModel, ErasePainterModel, bool>(
                builder: (_, isShowTip, child) {
                  final child = RepaintBoundary(
                    child: Selector<GameModel, bool>(
                      builder: (_, showMask, child) => CustomPaint(
                        painter:
                            _ErasePainter(image: snap.data, drawRect: _drawRect, model: model, isCorrect: showMask),
                      ),
                      selector: (_, model) => model.eraseDrawImpl()?.showMask,
                    ),
                  );

                  if (!isShowTip) return child;

                  return ErasePaintAnimation(
                    child: child,
                  );
                },
                selector: (_, model, paintModel) => model.eraseDrawImpl().hintCount == 0 && !paintModel.isPainting,
              ),
            ),
            Selector<GameModel, RectScope>(
              builder: (_, rect, child) => Positioned(
                left: rect?.left ?? 0,
                top: rect?.top ?? 0,
                child: EraseHook(),
              ),
              selector: (_, model) => model.eraseBean.hookScope,
            )
          ],
        ),
      ),
    );
  }
}

class ErasePaintAnimation extends StatefulWidget {
  const ErasePaintAnimation({this.child});

  final Widget child;

  @override
  _ErasePaintAnimationState createState() => _ErasePaintAnimationState();
}

class _ErasePaintAnimationState extends State<ErasePaintAnimation> with AnimationMixin {
  Animation _animation;

  @override
  void initState() {
    super.initState();
    _animation = CurvedAnimation(parent: controller, curve: Curves.ease);
    _animation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        controller.forward();
      }
    });
    controller.forward(from: 1.0);
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _animation,
      child: widget.child,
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

    if (image != null && drawRect != null && isCorrect) {
      final left = (size.width - drawRect.width) / 2;
      canvas.drawImageRect(image, Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble()),
          Rect.fromLTWH(left, drawRect.top, drawRect.width, drawRect.height), _imagePaint);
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
