import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

import 'base_erase_image_painter.dart';

class EraseImagePainterAnimSuitcaseZipper extends StatefulWidget {
  @override
  _EraseImagePainterAnimSuitcaseZipperState createState() => _EraseImagePainterAnimSuitcaseZipperState();
}

class _EraseImagePainterAnimSuitcaseZipperState extends State<EraseImagePainterAnimSuitcaseZipper> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);
    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, -5)),
          from: Duration.zero,
          to: Duration(milliseconds: 500),
          tag: 'offset',
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, -5), end: Offset(0, 5)),
          from: Duration(milliseconds: 500),
          to: Duration(milliseconds: 1500),
          tag: 'offset',
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, 5), end: Offset.zero),
          from: Duration(milliseconds: 1500),
          to: Duration(milliseconds: 2000),
          tag: 'offset',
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
          painter: _EraseImagePainter(model, gameContainerRect, _sequenceAnimation['offset']),
        ),
      ),
      selector: (_, model) => model.gameContainerRect ?? Rect.zero,
    );
  }
}

class _EraseImagePainter extends BaseEraseImagePainter {
  final Animation offsetAnim;

  _EraseImagePainter(EraseItemModel model, Rect gameContainerRect, this.offsetAnim) : super(model, gameContainerRect, listenable: offsetAnim);

  @override
  void preDrawImage(Canvas canvas, Size size, Offset offset, double scale) {
    var offsetValue = offsetAnim.value * scale;
    var matrix4 = Matrix4.identity()..translate(offsetValue.dx, offsetValue.dy);
    model.logic.updateMatrix(matrix4);

    canvas.transform(matrix4.storage);
  }
}
