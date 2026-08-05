import 'dart:math';

import 'package:bestBrain/pages/home_page/child/story_tutorial.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeSceneTutorial extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StoryTutorial(
      rotateTween: (pi*0.6).tweenTo(0.0),
      rotateAlign: Alignment(1.0, 4.0),
      repeatAlign: Alignment(1.0, 4.0),
      repeatRotate: (pi / 70),
      child: Transform.translate(
        offset: Offset(70.w, -180.w),
        child: Image.asset(
          R.assetsImagesHomeSceneTutorial,
          width: 294.w,
          height: 242.w,
        ),
      ),
    );
  }
}