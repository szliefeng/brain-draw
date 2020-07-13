import 'dart:math';

import 'package:flutter/material.dart';

class ClickScaleWidget extends StatefulWidget {
  final double width;
  final double height;
  final double scale;
  final Widget child;
  final VoidCallback onTap;

  const ClickScaleWidget({Key key, this.width, this.height, this.child, this.onTap, this.scale = 1.05})
      : assert(width != null && height != null),
        assert(child != null),
        super(key: key);

  @override
  _ClickScaleWidgetState createState() => _ClickScaleWidgetState();
}

class _ClickScaleWidgetState extends State<ClickScaleWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  CurvedAnimation _curved;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 30))
      ..addListener(() {
        setState(() {});
      });
    _curved = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _animation = Tween(begin: 1.0, end: widget.scale).animate(_curved);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  _onPointerDown(PointerDownEvent details) {
    _controller.forward();
  }

  _onPointerUp(PointerUpEvent details) {
    _controller.reverse();
    if (widget.onTap != null) {
      widget.onTap();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _animation,
      alignment: Alignment.center,
      child: Listener(
        onPointerDown: _onPointerDown,
        onPointerUp: _onPointerUp,
        behavior: HitTestBehavior.opaque,
        child: Container(
          width: max(widget.width, _controller.value * widget.width),
          height: max(widget.height, _controller.value * widget.height),
          alignment: Alignment.center,
          child: widget.child,
        ),
      ),
    );
  }
}
