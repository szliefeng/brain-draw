import 'dart:math';

import 'package:bestBrain/model/bean/brush_bean.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GamePen extends StatelessWidget {
  final Widget child;

  GamePen({required this.child});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GamePenModel(),
      child: Stack(
        children: <Widget>[
          child,
          _GamePen(),
        ],
      ),
    );
  }
}

class _GamePen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<GamePenModel>(context, listen: false).setContext(context);

    return Selector<GamePenModel, Tuple3>(
      builder: (_, tuple, child) {
        var eraseMode = tuple.item1;
        var show = tuple.item2;
        var brushBean = tuple.item3;

        if (!show || brushBean == null) {
          return SizedBox.shrink();
        }

        return _BrushWidget(eraseMode, show, brushBean);
      },
      selector: (_, model) => Tuple3(model.eraseMode, model.show, model.brushBean),
    );
  }
}

class _BrushWidget extends StatefulWidget {
  final bool eraseMode;
  final bool show;
  final BrushBean brushBean;

  _BrushWidget(this.eraseMode, this.show, this.brushBean);

  @override
  __BrushWidgetState createState() => __BrushWidgetState();
}

class __BrushWidgetState extends State<_BrushWidget> with TickerProviderStateMixin {
late   AnimationController _controller;
late   AnimationController _opacityController;

late   Animation<double> _animation;
late   Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _animation = Tween(begin: -pi / 200, end: pi / 200).animate(_controller);
    _controller.repeat(reverse: true);

    _opacityController = AnimationController(vsync: this, duration: Duration(milliseconds: 250));
    _opacityAnimation = Tween(begin: 1.0, end: 0.7).animate(_opacityController);

    if (widget.eraseMode) _opacityController.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _opacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _opacityController,
      builder: (_, child) => Opacity(
        opacity: widget.eraseMode ? _opacityAnimation.value : 1.0,
        child: child,
      ),
      child: Selector<GamePenModel, Offset>(
        builder: (_, offset, child) {
          return Transform.translate(
            offset: offset - Offset(widget.brushBean.width!.toDouble() / 2, widget.brushBean.height!.toDouble()),
            child: Transform.rotate(
              angle: widget.eraseMode ? 0 : pi / 6,
              alignment: Alignment.bottomCenter,
              child: RotationTransition(
                alignment: Alignment.bottomCenter,
                turns: _animation,
                child: Image.asset(
                  widget.brushBean.brushPic!,
                  width: widget.brushBean.width!.toDouble(),
                  height: widget.brushBean.height!.toDouble(),
                ),
              ),
            ),
          );
        },
        selector: (_, model) => model.offset,
      ),
    );
  }
}
