import 'dart:ui' as ui;

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:bestBrain/pages/erase_page/erase_hook.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class EraseSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      key: ErasePainterModel.paintKey,
      fit: StackFit.expand,
      children: [
        _EraseContainer(),
        /// 组合关卡的时候 显示对勾
        Selector<GameModel, RectScope>(
          builder: (_, rect, child) => Positioned(
            left: rect?.left ?? 0,
            top: rect?.top ?? 0,
            child: EraseHook(),
          ),
          selector: (_, model) => model.eraseBean?.hookScope,
        ),
      ],
    );
  }
}

class _EraseContainer extends StatefulWidget {
  @override
  __EraseContainerState createState() => __EraseContainerState();
}

class __EraseContainerState extends State<_EraseContainer> with SingleTickerProviderStateMixin {
  Rect _drawRect;
  AnimationController _controller;
  Animation _animation;

  @override
  void initState() {
    super.initState();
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

  /// 第一个正确内容  第二个错误内容
  Future<Tuple2<ui.Image, ui.Image>> _getMaskImageTuple2(EraseBean eraseBean) async {
    ui.Image correctMaskImage;
    ui.Image errorMaskImage;
    if (eraseBean.correctMaskImage != null) {
      correctMaskImage = await ImageUtils.getImageAsset(eraseBean.correctMaskImage);
    }
    if (eraseBean.errorMaskImage != null) {
      errorMaskImage = await ImageUtils.getImageAsset(eraseBean.errorMaskImage);
    }

    return Tuple2(correctMaskImage, errorMaskImage);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, Tuple5>(
      selector: (_, model) => Tuple5(model.customsPass, model.baseGame.isCorrect, model.baseGame.baseBean, model.eraseDrawImpl()?.showMask ?? false, model.isEraseMode),
      builder: (_, tuple, child) {
        int customsPass = tuple.item1;
        bool isCorrect = tuple.item2;
        BaseGameBean gameBean = tuple.item3;
        bool showMask = tuple.item4;
        bool isEraseMode = tuple.item5;

        bool isEmpty = isCorrect || !showMask || !isEraseMode;
        if (isEmpty) {
          child = SizedBox.shrink();
        } else {
          child = FutureBuilder(
            future: _getMaskImageTuple2(gameBean as EraseBean),
            initialData: null,
            builder: (context, snap) {
              if (snap.data == null || _drawRect == null) return SizedBox.shrink();

              return Selector2<GameModel, ErasePainterModel, bool>(
                builder: (_, isShowTip, child) {
                  // 提示的时候 没有播动画 就开始播动画
                  if (isShowTip && !_controller.isAnimating) _controller.forward();
                  // 在播动画 并且不提示 先复位 再停止动画
                  if (_controller.isAnimating && !isShowTip) {
                    _controller.reset();
                    _controller.stop();
                  }

                  return ChangeNotifierProvider(
                    create: (_) => EraseIdentifyModel(),
                    child: ErasePaint(_drawRect, snap.data, _animation),
                  );
                },
                selector: (_, model, paintModel) => model.eraseDrawImpl().hintCount == 0 && !paintModel.isPainting,
              );
            },
          );
        }

        child = Container(
          key: ValueKey(
            '${customsPass}_${gameBean?.umentTag}',
          ),
          child: child,
        );

        return AnimatedSwitcher(
          transitionBuilder: (child, transitions) {
            return MySlideTransition(
              child: child,
              direction: AxisDirection.left,
              position: transitions,
            );
          },
          duration: Duration(milliseconds: isEmpty ? 0 : 250),
          child: child,
        );
      },
    );
  }
}

class ErasePaint extends StatelessWidget {
  final Rect drawRect;
  final Tuple2<ui.Image, ui.Image> imageTuple2;
  final Animation animation;

  ErasePaint(this.drawRect, this.imageTuple2, this.animation);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<ErasePainterModel>(context, listen: false);
    var penModel = Provider.of<GamePenModel>(context, listen: false);
    var gameModel = Provider.of<GameModel>(context, listen: false);
    var identifyModel = Provider.of<EraseIdentifyModel>(context, listen: false)..setContext(context, model, gameModel);

    return Stack(
      fit: StackFit.expand,
      children: [
        Selector<EraseIdentifyModel, bool>(
          builder: (_, lock, child) => IgnorePointer(
            ignoring: lock,
            child: Listener(
              onPointerDown: (event) {
                penModel.logic.eraseMode();

                model.setPaintOffset(Offset(penModel.brushBean.width * 0.2, -penModel.brushBean.height * 0.4));

                model.onPointDown(event);
                if (!gameModel.baseGame.isCorrect) {
                  penModel.logic.updateOffset(event.localPosition);
                }
              },
              onPointerMove: (event) {
                model.onPointMove(event);
                if (!gameModel.baseGame.isCorrect) {
                  penModel.logic.updateOffset(event.localPosition);
                }
              },
              onPointerUp: (event) async {
                penModel.logic.hide();
                model.onPointUp(event);

                if (await identifyModel.getIdentifyPixes()) {
                  //过关
                  gameModel.eraseDrawImpl().answerCorrect();
                }

                model.reset();
              },
              onPointerCancel: (event) async {
                penModel.logic.hide();
                model.onPointCancel(event);

                if (await identifyModel.getIdentifyPixes()) {
                  //过关
                  gameModel.eraseDrawImpl().answerCorrect();
                }

                model.reset();
              },
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _ErasePainter(imageTuple: imageTuple2, drawRect: drawRect, model: model, animation: animation),
                ),
              ),
            ),
          ),
          selector: (_, model) => model.lock,
        ),
      ],
    );
  }
}

class _ErasePainter extends CustomPainter {
  _ErasePainter({this.imageTuple, this.drawRect, this.model, this.animation}) : super(repaint: Listenable.merge([model, animation])) {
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

  ///需要被擦除的图片的paint
  Paint _imagePaint;

  ///橡皮擦的paint
  Paint _erasePaint;

  Animation animation;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(null, Paint());
    if (imageTuple != null && drawRect != null) {
      final left = (size.width - drawRect.width) / 2;

      // 错误内容
      if (imageTuple.item2 != null) {
        _imagePaint.color = _imagePaint.color.withOpacity(1);
        canvas.drawImageRect(imageTuple.item2, Rect.fromLTWH(0, 0, imageTuple.item2.width.toDouble(), imageTuple.item2.height.toDouble()),
            Rect.fromLTWH(left, drawRect.top, drawRect.width, drawRect.height), _imagePaint);
      }

      // 正确内容
      if (imageTuple.item1 != null) {
        _imagePaint.color = _imagePaint.color.withOpacity(animation.value);
        canvas.drawImageRect(imageTuple.item1, Rect.fromLTWH(0, 0, imageTuple.item1.width.toDouble(), imageTuple.item1.height.toDouble()),
            Rect.fromLTWH(left, drawRect.top, drawRect.width, drawRect.height), _imagePaint);
      }
    }

    //画线
    canvas.drawPath(model.path, _erasePaint);

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _ErasePainter oldDelegate) {
    return oldDelegate.model.path != model.path || oldDelegate.imageTuple != imageTuple;
  }
}
