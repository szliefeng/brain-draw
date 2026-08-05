import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HandTipWidget extends StatefulWidget {
  @override
  _HandTipWidgetState createState() => _HandTipWidgetState();
}

class _HandTipWidgetState extends State<HandTipWidget> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   Animation<Offset> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 400))..repeat(reverse: true);
    _animation = Tween(begin: Offset(-0.1, -0.1), end: Offset(0.1, 0.1)).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _animation,
      child: Image.asset(R.assetsImagesHomeHand, width: 86.w, height: 79.w),
    );
  }
}
