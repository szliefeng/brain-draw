import 'dart:math';

import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GamePen extends StatelessWidget {
  final Widget child;

  GamePen({@required this.child});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => GamePenModel(),
      child: _GamePen(child: child),
    );
  }
}

class _GamePen extends StatelessWidget {
  final Widget child;

  _GamePen({@required this.child});

  @override
  Widget build(BuildContext context) {
    Provider.of<GamePenModel>(context, listen: false).setContext(context);

    return Stack(
      children: <Widget>[
        child,
        _BrushWidget(),
      ],
    );
  }
}

class _BrushWidget extends StatefulWidget {
  @override
  __BrushWidgetState createState() => __BrushWidgetState();
}

class __BrushWidgetState extends State<_BrushWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _animation = Tween(begin: -pi / 200, end: pi / 200).animate(_controller);
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Selector<GamePenModel, Tuple4>(
      builder: (_, tuple, child) {
        var brushBean = tuple.item1;
        var offset = tuple.item2;
        var show = tuple.item3;
        var eraseMode = tuple.item4;

        if (!show || brushBean == null) {
          return SizedBox.shrink();
        }

        return Transform.translate(
          offset: offset - Offset(brushBean.width.toDouble() / 2, brushBean.height.toDouble()),
          child: Transform.rotate(
            angle: eraseMode ? 0 : pi / 6,
            alignment: Alignment.bottomCenter,
            child: RotationTransition(
              alignment: Alignment.bottomCenter,
              turns: _animation,
              child: Image.asset(
                brushBean.brushPic,
                width: brushBean.width.toDouble(),
                height: brushBean.height.toDouble(),
              ),
            ),
          ),
        );
      },
      selector: (_, model) => Tuple4(model.brushBean, model.offset, model.show, model.eraseMode),
    );
  }
}
