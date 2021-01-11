import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter.dart';
import 'package:bestBrain/pages/game_page/child/game_answer_flashing.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:supercharged/supercharged.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/provider/game_model/paint_board_model.dart';
import 'package:simple_animations/simple_animations.dart';

class PaintBoardSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
        builder: (_, isErase, child) => isErase == true ? EraseSelector() : PaintBoard(),
        selector: (_, model) => model.isEraseMode);
  }
}

class PaintBoard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<PaintBoardModel>(context, listen: false).setContext(context);
    var gameModel = Provider.of<GameModel>(context, listen: false);
    return Selector<PaintBoardModel, bool>(
      builder: (_, lock, child) => IgnorePointer(
        ignoring: lock,
        child: ClipRect(
          child: Stack(
            fit: StackFit.expand,
            children: [
              _AnswerRangeBoxWidget(gameModel),
              _AnswerImage(gameModel: gameModel),
              Consumer<PaintBoardModel>(
                builder: (context, model, child) => IgnorePointer(
                  ignoring: model.lock,
                  child: Listener(
                    onPointerDown: (event) {
                      model.onPointerDown(event, gameModel);
                    },
                    onPointerMove: (event) {
                      model.onPointerMove(event, gameModel);
                    },
                    onPointerUp: model.onPointerUp,
                    onPointerCancel: model.onPointerCancel,
                    child: RepaintBoundary(
                      child: CustomPaint(
                        painter: _Painter(model),
                      ),
                    ),
                  ),
                ),
              ),
              Align(alignment: Alignment.topLeft, child: GameAnswerFlashing()),
            ],
          ),
        ),
      ),
      selector: (_, model) => model.lock,
    );
  }
}

class _Painter extends CustomPainter {
  final PaintBoardModel model;

  _Painter(this.model);

  @override
  void paint(Canvas canvas, Size size) {
    model.onDraw(canvas, size);
  }

  @override
  bool shouldRepaint(_Painter oldDelegate) {
    return true;
  }
}

class _AnswerImage extends StatelessWidget {
  const _AnswerImage({this.gameModel});

  final GameModel gameModel;

  @override
  Widget build(BuildContext context) {
    return Selector<PaintBoardModel, int>(
      selector: (_, model) => model.device,
      builder: (_, device, child) => Consumer<GameDrawAnswerModel>(builder: (context, model, child) {
        final paint = RepaintBoundary(
          child: CustomPaint(
            key: GameDrawAnswerModel.paintKey,
            painter: _AnswerImagePaint(model, gameModel),
          ),
        );

        if (gameModel.baseGame.gameHelpModel.isShowTutorial) {
          return paint;
        }

        if (gameModel.customsPass < 3 && gameModel.gameMode == normalMode && device == null) {
          return _AnswerImageWidget(paint);
        } else {
          return paint;
        }
      }),
    );
  }
}

class _AnswerImageWidget extends StatefulWidget {
  const _AnswerImageWidget(this.child);

  final Widget child;

  @override
  __AnswerImageWidgetState createState() => __AnswerImageWidgetState();
}

class __AnswerImageWidgetState extends State<_AnswerImageWidget> with AnimationMixin {
  Animation<int> _opacity;

  @override
  void initState() {
    super.initState();
    _opacity = 0.tweenTo(1).curved(Curves.easeInOutCirc).animate(controller);
    controller.repeat(reverse: true, period: 500.milliseconds);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _opacity,
      builder: (_, child) => Opacity(
        opacity: _opacity.value.toDouble(),
        child: child,
      ),
      child: widget.child,
    );
  }
}

class _AnswerRangeBoxWidget extends StatelessWidget {
  const _AnswerRangeBoxWidget(this.gameModel);

  final GameModel gameModel;

  @override
  Widget build(BuildContext context) {
    return Selector<PaintBoardModel, bool>(
      builder: (_, isTouch, child) => Opacity(
        opacity: isTouch ? 0.5 : 1.0,
        child: child,
      ),
      selector: (_, model) => model.device != null && gameModel?.gameProfile != null && gameModel?.hintCount == 2,
      child: Consumer<GameDrawAnswerModel>(
        builder: (_, model, child) => RepaintBoundary(
          child: CustomPaint(
            painter: _AnswerRangeBoxPaint(model, gameModel),
          ),
        ),
      ),
    );
  }
}

class _AnswerRangeBoxPaint extends CustomPainter {
  final GameDrawAnswerModel model;

  final GameModel gameModel;

  _AnswerRangeBoxPaint(this.model, this.gameModel);

  @override
  void paint(Canvas canvas, Size size) {
    //第一次提示时画出当前的画框出来
    model.drawRange(canvas, gameModel);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}

class _AnswerImagePaint extends CustomPainter {
  final GameDrawAnswerModel model;

  final GameModel gameModel;

  _AnswerImagePaint(this.model, this.gameModel);

  @override
  void paint(Canvas canvas, Size size) {
    //显示第二次提示的画的结果,当在第一关的时候直接显示。
    model.drawAnswer(canvas, gameModel);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
