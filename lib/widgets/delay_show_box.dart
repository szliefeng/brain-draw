import 'dart:async';

import 'package:flutter/material.dart';

class DelayShowBox extends StatefulWidget {
  final Widget? child;

  final Duration delay;

  final Duration time;

  DelayShowBox(
      {this.child, this.delay = const Duration(milliseconds: 200), this.time = const Duration(milliseconds: 300)})
      : assert(delay != null),
        assert(child != null);

  @override
  _DelayShowWidgetState createState() => _DelayShowWidgetState();
}

class _DelayShowWidgetState extends State<DelayShowBox> {
  double _opacity = 0.0;

late   Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(widget.delay, () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _opacity,
      duration: widget.time,
      child: widget.child,
    );
  }
}
