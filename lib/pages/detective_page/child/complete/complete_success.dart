import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:oktoast/oktoast.dart';

class CompleteSuccess extends StatefulWidget {
  @override
  _CompleteSuccessState createState() => _CompleteSuccessState();
}

class _CompleteSuccessState extends State<CompleteSuccess> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;
  Timer _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, 200), end: Offset.zero),
          from: Duration.zero,
          to: const Duration(milliseconds: 500),
          tag: 'offset',
          curve: Curves.ease,
        )
        .animate(_controller);

    _controller.forward();

    //模拟盖章动画完成后，
    _timer = Timer(const Duration(milliseconds: 2000), () {
      _controller?.reverse();
      showToast('切到监狱页面');
    });
  }

  @override
  void dispose() {
    _controller?.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Align(
          alignment: Alignment.bottomCenter,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, child) => Transform.translate(
              offset: _sequenceAnimation['offset']?.value,
              child: child,
            ),
            child: _content(),
          ),
        ),
      ],
    );
  }

  Widget _content() {
    return Container(
      height: 200,
      width: 250,
      color: Colors.green,
      child: Text('正确，出来盖章，然后自动收回去，切到监狱页面'),
    );
  }
}
