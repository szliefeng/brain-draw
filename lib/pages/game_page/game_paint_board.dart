import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/provider/paint_board_model.dart';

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
              Consumer<GameDrawAnswerModel>(
                builder: (context, model, child) => RepaintBoundary(
                  child: CustomPaint(
                    key: model.paintKey,
                    painter: _AnswerPaint(model, gameModel),
                  ),
                ),
              ),
              Consumer<PaintBoardModel>(
                builder: (context, model, child) => IgnorePointer(
                  ignoring: model.lock,
                  child: Listener(
                    onPointerDown: (event){
                      model.onPointerDown(event,gameModel);
                    },
                    onPointerMove: (event){
                      model.onPointerMove(event,gameModel);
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

class _AnswerPaint extends CustomPainter {
  final GameDrawAnswerModel model;

  final GameModel gameModel;

  _AnswerPaint(this.model, this.gameModel);

  @override
  void paint(Canvas canvas, Size size) {
    //第一次提示时画出当前的画框出来
    model.drawRange(canvas, gameModel);

    //显示第二次提示的画的结果,当在第一关的时候直接显示。
    model.drawAnswer(canvas, gameModel);
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) {
    return true;
  }
}
