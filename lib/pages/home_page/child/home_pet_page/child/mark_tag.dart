import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:supercharged/supercharged.dart';

class MarkTag extends StatelessWidget {
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: CustomAnimation<double>(
        tween: 0.0.tweenTo(2.0.w),
        duration: 1.seconds,
        control: CustomAnimationControl.MIRROR,
        builder: (_, child, data) => Transform.translate(offset: Offset(0.0, data), child: child),
        child: Image.asset(R.assetsImagesIcHomeChristmasTag, width: 20.w, height: 20.w),
      ),
    );
  }
}
