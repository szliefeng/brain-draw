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
import 'package:tuple/tuple.dart';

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

class _ErasePaintState extends State<ErasePaint> with SingleTickerProviderStateMixin{
  Rect _drawRect;

  GameModel _gameModel;

  GamePenModel _penModel;

  AnimationController _controller;
  Animation _animation;

  @override
  void initState() {
    super.initState();
    _gameModel = Provider.of<GameModel>(context, listen: false);
    _penModel = Provider.of<GamePenModel>(context, listen: false);

    _controller = AnimationController(vsync: this, duration: Duration(seconds: 1));
    _animation = Tween<double>(begin: 1.0, end: 0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _animation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });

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

  /// 第一个正确内容  第二个错误内容
  Future<Tuple2<ui.Image, ui.Image>> _getMaskImageTuple2() async {
    ui.Image correctMaskImage;
    ui.Image errorMaskImage;
    if (_gameModel.eraseBean.correctMaskImage != null) {
      correctMaskImage = await ImageUtils.getImageAsset(_gameModel.eraseBean.correctMaskImage);
    }
    if (_gameModel.eraseBean.errorMaskImage != null) {
      errorMaskImage = await ImageUtils.getImageAsset(_gameModel.eraseBean.errorMaskImage);
    }

    return Tuple2(correctMaskImage, errorMaskImage);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<ErasePainterModel>(context, listen: false);
    final identifyModel = Provider.of<EraseIdentifyModel>(context, listen: false);

    return FutureBuilder<Tuple2<ui.Image, ui.Image>>(
      future: _getMaskImageTuple2(),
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
                  // 提示的时候 没有播动画 就开始播动画
                  if(isShowTip && !_controller.isAnimating) _controller.forward();
                  // 在播动画 并且不提示 先复位 再停止动画
                  if (_controller.isAnimating && !isShowTip) {
                    _controller.reset();
                    _controller.stop();
                  }

                  return RepaintBoundary(
                    child: Selector<GameModel, bool>(
                      builder: (_, showMask, child) => CustomPaint(
                        painter:
                            _ErasePainter(imageTuple: snap.data, drawRect: _drawRect, model: model, isCorrect: showMask, animation: _animation),
                      ),
                      selector: (_, model) => model.eraseDrawImpl()?.showMask,
                    ),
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

class _ErasePainter extends CustomPainter {
  _ErasePainter({this.imageTuple, this.drawRect, this.isCorrect, this.model,  this.animation}) : super(repaint: Listenable.merge([model, animation])) {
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

  /// 第一个正确内容  第二个错误内容
  final Tuple2<ui.Image, ui.Image> imageTuple;

  final ErasePainterModel model;

  final Rect drawRect;

  final bool isCorrect;

  ///需要被擦除的图片的paint
  Paint _imagePaint;

  ///橡皮擦的paint
  Paint _erasePaint;

  Animation animation;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(null, Paint());
    if (imageTuple != null && drawRect != null && isCorrect) {
      final left = (size.width - drawRect.width) / 2;
      // 正确内容
      if(imageTuple.item1 != null){
        _imagePaint.color = _imagePaint.color.withOpacity(animation.value);
        canvas.drawImageRect(imageTuple.item1, Rect.fromLTWH(0, 0, imageTuple.item1.width.toDouble(), imageTuple.item1.height.toDouble()),
            Rect.fromLTWH(left, drawRect.top, drawRect.width, drawRect.height), _imagePaint);
      }

      // 错误内容
      if(imageTuple.item2 != null){
        _imagePaint.color = _imagePaint.color.withOpacity(1);
        canvas.drawImageRect(imageTuple.item2, Rect.fromLTWH(0, 0, imageTuple.item2.width.toDouble(), imageTuple.item2.height.toDouble()),
            Rect.fromLTWH(left, drawRect.top, drawRect.width, drawRect.height), _imagePaint);
      }
    }

    //画线
    canvas.drawPath(model.path, _erasePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ErasePainter oldDelegate) {
    return oldDelegate.model.path != model.path || oldDelegate.imageTuple != imageTuple || oldDelegate.isCorrect != isCorrect;
  }
}
