import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GamePenAnimationWidget extends StatefulWidget {
  @override
  _GamePenAnimationWidgetState createState() => _GamePenAnimationWidgetState();
}

class _GamePenAnimationWidgetState extends State<GamePenAnimationWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 550));
    _animation = Tween(begin: 0.03, end: 1 / 12).animate(_controller);
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PaintBoardModel>(
        builder: (context, model, child) => Positioned(
              left: model.lastOffset.dx - 23,
              top: model.lastOffset.dy - 224,
              child: Visibility(
                visible: model.device == null ? false : true,
                child: RotationTransition(
                    alignment: Alignment.bottomCenter,
                    turns: _animation,
                    child: Image.asset(R.assetsImagesGamePencil, width: 46, height: 224)),
              ),
            ));
  }
}
