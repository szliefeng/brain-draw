import 'dart:math';

import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryTutorial extends StatefulWidget {
  const StoryTutorial(
      {required this.rotateTween,
      this.rotateTime = const Duration(milliseconds: 500),
      this.rotateDelayTime = const Duration(milliseconds: 0),
      this.repeatRotate = (-pi / 70),
      this.repeatDelayTime = const Duration(milliseconds: 500),
      this.repeatTime = const Duration(milliseconds: 500),
      this.rotateAlign = const Alignment(0.0, 0.0),
      this.repeatAlign = const Alignment(0.0, 0.0),
      required this.child,
      Key? key})
      : assert(rotateTween != null),
        super(key: key);

  final Tween rotateTween;

  final Duration rotateTime;

  final Duration rotateDelayTime;

  final double repeatRotate;

  final Duration repeatTime;

  final Duration repeatDelayTime;

  final Widget child;

  final Alignment rotateAlign;

  final Alignment repeatAlign;

  @override
  _StoryTutorialState createState() => _StoryTutorialState();
}

class _StoryTutorialState extends State<StoryTutorial> with AnimationMixin {
  late MultiTween<DefaultAnimationProperties> _rotateTween;
  late MultiTween<DefaultAnimationProperties> _repeatRotateTween;

  @override
  void initState() {
    super.initState();
    _rotateTween = MultiTween<DefaultAnimationProperties>()
      ..add(DefaultAnimationProperties.rotation, widget.rotateTween, widget.rotateTime, Curves.ease);
    _repeatRotateTween = MultiTween<DefaultAnimationProperties>()
      ..add(DefaultAnimationProperties.rotation, 0.0.tweenTo(widget.repeatRotate), widget.repeatTime)
      ..add(DefaultAnimationProperties.rotation, (widget.repeatRotate).tweenTo(0.0), widget.repeatTime);
  }

  @override
  Widget build(BuildContext context) {
    return CustomAnimation<MultiTweenValues<DefaultAnimationProperties>>(
      builder: (_, child, value) => Transform.rotate(
        alignment: widget.repeatAlign,
        angle: value.get(DefaultAnimationProperties.rotation),
        child: child,
      ),
      tween: _repeatRotateTween,
      duration: _repeatRotateTween.duration,
      delay: widget.repeatDelayTime,
      control: CustomAnimationControl.loop,
      child: CustomAnimation<MultiTweenValues<DefaultAnimationProperties>>(
        builder: (_, child, value) => Transform.rotate(
          alignment: widget.rotateAlign,
          angle: value.get(DefaultAnimationProperties.rotation),
          child: child,
        ),
        tween: _rotateTween,
        duration: _rotateTween.duration,
        delay: widget.rotateDelayTime,
        control: CustomAnimationControl.play,
        child: widget.child,
      ),
    );
  }
}

class StoryTutorialStep1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StoryTutorial(
      rotateTween: (pi / 2).tweenTo(0.0),
      rotateAlign: Alignment.bottomLeft,
      repeatAlign: Alignment.bottomLeft,
      child: Transform.translate(
        offset: Offset(35.w, -178.w),
        child: Image.asset(
          R.assetsImagesIcStoryTutorialHand1,
          width: 288.w,
          height: 219.w,
        ),
      ),
    );
  }
}

class StoryTutorialStep2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StoryTutorial(
      rotateTween: (-pi*0.8).tweenTo(0.0),
      rotateAlign: Alignment(2.0, -2.0),
      repeatAlign: Alignment(2.0, -2.0),
      child: Transform.translate(
        offset: Offset(-30.w, 25.w),
        child: Image.asset(
          R.assetsImagesIcStoryTutorialHand2,
          width: 287.w,
          height: 216.w,
        ),
      ),
    );
  }
}

class StoryTutorialStep3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StoryTutorial(
      rotateTween: (-pi*0.8).tweenTo(0.0),
      rotateAlign: Alignment(2.0, -2.0),
      repeatAlign: Alignment(2.0, -2.0),
      child: Transform.translate(
        offset: Offset(20.w, 150.w),
        child: Image.asset(
          R.assetsImagesIcStoryTutorialHand3,
          width: 282.w,
          height: 201.w,
        ),
      ),
    );
  }
}
