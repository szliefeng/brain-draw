import 'package:flutter/material.dart';

class DelayShowBox extends StatefulWidget {
  final Widget child;

  final Duration delay;

  DelayShowBox({this.child, this.delay})
      : assert(delay != null),
        assert(child != null);

  @override
  _DelayShowWidgetState createState() => _DelayShowWidgetState();
}

class _DelayShowWidgetState extends State<DelayShowBox> {
  double _opacity = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      setState(() {
        _opacity = 1.0;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: _opacity,
      duration: Duration(milliseconds: 300),
      child: widget.child,
    );
  }
}
