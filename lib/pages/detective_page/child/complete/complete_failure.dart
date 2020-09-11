import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

class CompleteFailure extends StatefulWidget {
  @override
  _CompleteFailureState createState() => _CompleteFailureState();
}

class _CompleteFailureState extends State<CompleteFailure> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;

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
  }

  @override
  void dispose() {
    _controller?.dispose();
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
              offset: _sequenceAnimation['offset'].value,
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
      color: Colors.red,
      child: Column(
        children: <Widget>[
          Text(
            '错误',
            style: TextStyle(fontSize: 30, color: Colors.white),
          ),
          RaisedButton(
            onPressed: () => Provider.of<DetectiveModel>(context, listen: false).logic.onReChoose(_controller),
            child: Text('看广告，再挑一次'),
          ),
          RaisedButton(
            onPressed: () => Provider.of<DetectiveModel>(context, listen: false).logic.onNoThanks(_controller),
            child: Text('不用，谢谢'),
          ),
        ],
      ),
    );
  }
}
