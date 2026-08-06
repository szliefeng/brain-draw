import 'dart:math';

import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

import 'base_erase_image_painter.dart';

class EraseImagePainterAnimStudentBubble extends StatefulWidget {
  @override
  _EraseImagePainterAnimStudentBubbleState createState() => _EraseImagePainterAnimStudentBubbleState();
}

class _EraseImagePainterAnimStudentBubbleState extends State<EraseImagePainterAnimStudentBubble> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    var scale = 1.2;

    _controller = AnimationController(vsync: this);
    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: scale),
          from: Duration.zero,
          to: Duration(milliseconds: 500),
          tag: 'scale',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: scale, end: 1.0),
          from: Duration(milliseconds: 500),
          to: Duration(milliseconds: 1000),
          tag: 'scale',
        )
        .animate(_controller);

    var model = Provider.of<EraseItemModel>(context, listen: false);
    model.logic.initAnimController(_controller);

    _controller.repeat();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<EraseItemModel>(context, listen: false)..setContext(context);

    return Selector<GameModel, Rect>(
      builder: (_, gameContainerRect, child) => RepaintBoundary(
        child: CustomPaint(
          painter: _EraseImagePainter(model, gameContainerRect, _sequenceAnimation['scale']),
        ),
      ),
      selector: (_, model) => model.gameContainerRect ?? Rect.zero,
    );
  }
}

class _EraseImagePainter extends BaseEraseImagePainter {
  final Animation scaleAnim;

  _EraseImagePainter(EraseItemModel model, Rect gameContainerRect, this.scaleAnim) : super(model, gameContainerRect, listenable: scaleAnim);

  @override
  void preDrawImage(Canvas canvas, Size size, Offset offset, double scale) {
    var scaleValue = scaleAnim.value;

    var pivot = Offset(size.width * 0.75, size.height * 0.52);

    var matrix4 = Matrix4.identity();
    matrix4.translate(pivot.dx, pivot.dy);
    matrix4.scale(scaleValue);
    matrix4.translate(-pivot.dx, -pivot.dy);

    model.logic.updateMatrix(matrix4);

    canvas.transform(matrix4.storage);
  }
}
