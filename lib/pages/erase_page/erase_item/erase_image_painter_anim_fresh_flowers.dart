import 'dart:math';

import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

import 'base_erase_image_painter.dart';

class EraseImagePainterAnimFreshFlowers extends StatefulWidget {
  @override
  _EraseImagePainterAnimFreshFlowersState createState() => _EraseImagePainterAnimFreshFlowersState();
}

class _EraseImagePainterAnimFreshFlowersState extends State<EraseImagePainterAnimFreshFlowers> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    var angle = pi / 36;

    _controller = AnimationController(vsync: this);
    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: -angle),
          from: Duration.zero,
          to: Duration(milliseconds: 500),
          tag: 'rotate',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: -angle, end: angle),
          from: Duration(milliseconds: 500),
          to: Duration(milliseconds: 1500),
          tag: 'rotate',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: angle, end: 0),
          from: Duration(milliseconds: 1500),
          to: Duration(milliseconds: 2000),
          tag: 'rotate',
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
          painter: _EraseImagePainter(model, gameContainerRect, _sequenceAnimation['rotate']),
        ),
      ),
      selector: (_, model) => model.gameContainerRect ?? Rect.zero,
    );
  }
}

class _EraseImagePainter extends BaseEraseImagePainter {
  final Animation rotateAnim;

  _EraseImagePainter(EraseItemModel model, Rect gameContainerRect, this.rotateAnim) : super(model, gameContainerRect, listenable: rotateAnim);

  @override
  void preDrawImage(Canvas canvas, Size size, Offset offset, double scale) {
    // var offsetValue = offsetAnim.value * scale;

    var pivot = Offset(size.width * 0.22, size.height * 0.55);

    var matrix4 = Matrix4.identity();
    matrix4.translate(pivot.dx, pivot.dy);
    matrix4.rotateZ(rotateAnim.value);
    matrix4.translate(-pivot.dx, -pivot.dy);

    model.logic.updateMatrix(matrix4);

    canvas.transform(matrix4.storage);
  }
}
