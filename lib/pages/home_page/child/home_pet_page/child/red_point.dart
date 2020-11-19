import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

class RedPoint extends StatefulWidget {
  @override
  _RedPointState createState() => _RedPointState();
}

class _RedPointState extends State<RedPoint> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 500));

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _controller.drive(Tween(begin: 1.0, end: 1.2)),
      child: Transform.translate(
        offset: Offset(1.5.w, -2.5.w),
        child: Image.asset(
          R.assetsImagesIcRedPoint,
          width: 15.w,
        ),
      ),
    );
  }
}
