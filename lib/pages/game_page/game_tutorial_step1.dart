import 'dart:math';

import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class GameTutorialStep1 extends StatefulWidget {
  @override
  _GameTutorialStep1State createState() => _GameTutorialStep1State();
}

class _GameTutorialStep1State extends State<GameTutorialStep1> with TickerProviderStateMixin {
late   AnimationController _controller;
late   AnimationController _repeatController;
late   Animation _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);
    _repeatController = AnimationController(vsync: this);

    double beginAngle = -pi / 3;
    double endAngle = 0;
    Duration delayDuration = const Duration(milliseconds: 250);
    Duration moveDuration = const Duration(milliseconds: 500);

    double repeatAngle = pi / 70;
    Duration repeatDuration = const Duration(milliseconds: 500);

    SequenceAnimation sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween(begin: beginAngle, end: beginAngle),
          from: Duration.zero,
          to: delayDuration,
          tag: 'angle',
        )
        .addAnimatable(
          animatable: Tween(begin: beginAngle, end: endAngle),
          from: delayDuration,
          to: delayDuration + moveDuration,
          tag: 'angle',
          curve: Curves.ease,
        )
        .animate(_controller);

    _animation = sequenceAnimation['angle'];

    _controller.forward();

    SequenceAnimation repeatSequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: endAngle, end: endAngle - repeatAngle),
          from: Duration.zero,
          to: repeatDuration,
          tag: 'angle',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: endAngle - repeatAngle, end: endAngle),
          from: repeatDuration,
          to: repeatDuration * 2,
          tag: 'angle',
          curve: Curves.ease,
        )
        .animate(_repeatController);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          _animation = repeatSequenceAnimation['angle'];
        });

        _repeatController.repeat();
      }
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    _repeatController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, child) => Transform.rotate(
        angle: _animation.value,
        origin: Offset(-178, 148),
        child: child,
      ),
      child: Transform.translate(
        offset: Offset(-178, 0),
        child: Transform.rotate(
          angle: pi / 2 - pi / 10,
          alignment: Alignment.topRight,
          child: Image.asset(
            R.assetsImagesTutorialHand,
            width: 148,
          ),
        ),
      ),
    );
  }
}
