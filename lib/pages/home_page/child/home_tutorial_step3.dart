import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:native_color/native_color.dart';

class HomeTutorialStep3 extends StatefulWidget {
  @override
  _HomeTutorialStep3State createState() => _HomeTutorialStep3State();
}

class _HomeTutorialStep3State extends State<HomeTutorialStep3> with TickerProviderStateMixin {
  AnimationController _controller;
  AnimationController _repeatController;
  Animation _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);
    _repeatController = AnimationController(vsync: this);

    double beginAngle = pi / 3;
    double endAngle = -pi / 12;
    Duration delayDuration = const Duration(milliseconds: 0);
    Duration moveDuration = const Duration(milliseconds: 500);

    double repeatAngle = -pi / 12;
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
    return Column(
      children: <Widget>[
        Transform.translate(
          offset: Offset(convertWidth(context, -120), convertWidth(context, -150)),
          child: Text(
            S.of(context).home_tutorial_step3,
            style: TextStyle(color: HexColor('#FFCB20'), fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        AnimatedBuilder(
          animation: _animation,
          builder: (_, child) => Transform.rotate(
            angle: _animation.value,
            // origin: Offset(-178, 148),
            child: child,
          ),
          child: Transform.translate(
            offset: Offset(convertWidth(context, 40), convertWidth(context, -200)),
            child: Image.asset(
              R.assetsImagesHomeTutorialHand,
              width: convertWidth(context, 287),
              height: convertWidth(context, 219),
            ),
          ),
        ),
      ],
    );
  }
}
