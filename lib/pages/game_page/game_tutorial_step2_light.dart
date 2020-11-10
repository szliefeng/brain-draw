import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class GameTutorialStep2Light extends StatefulWidget {
  @override
  _GameTutorialStep2LightState createState() => _GameTutorialStep2LightState();
}

class _GameTutorialStep2LightState extends State<GameTutorialStep2Light> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    Duration moveDuration = const Duration(milliseconds: 500);
    Duration opacityDuration = const Duration(milliseconds: 500);

    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, -40)),
          from: Duration.zero,
          to: moveDuration,
          tag: 'offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: 1.0, end: 1.0),
          from: Duration.zero,
          to: moveDuration,
          tag: 'opacity',
        )
        .addAnimatable(
          animatable: Tween(begin: 1.0, end: 0.0),
          from: moveDuration,
          to: moveDuration + opacityDuration,
          tag: 'opacity',
          curve: Curves.ease,
        )
        .animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.translate(
        offset: _sequenceAnimation['offset'].value,
        child: Opacity(
          opacity: _sequenceAnimation['opacity'].value,
          child: child,
        ),
      ),
      child: Transform.translate(
        offset: Offset(-40, -60),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Image.asset(
              R.assetsImagesStoreCoinPic,
              width: 36,
            ),
            SizedBox(width: 5),
            StrokeTextWidget(
              text: '-100',
              fontSize: 24,
              secondColor: Color(0xffFFCB20),
            ),
          ],
        ),
      ),
    );
  }
}
