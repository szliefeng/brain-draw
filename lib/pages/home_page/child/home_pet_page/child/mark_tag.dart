import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class MarkTag extends StatelessWidget {
  const MarkTag({this.child});

  final Widget? child;

  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomAnimation<double>(
        tween: 0.0.tweenTo(2.0.w),
        duration: 1.seconds,
        control: CustomAnimationControl.mirror,
        builder: (_, child, data) => Transform.translate(offset: Offset(0.0, data), child: child),
        child: child,
      ),
    );
  }
}
