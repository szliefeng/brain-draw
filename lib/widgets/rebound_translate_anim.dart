import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class ReboundTranslationAnim extends StatefulWidget {
  final Widget child;
  final Offset beginOffset;
  final Duration beginDuration;
  final Duration offsetDuration;
  final Duration opacityDuration;
  final VoidCallback? callback;
  final double period;

  ReboundTranslationAnim({
    required this.child,
    this.beginOffset = const Offset(0, 20),
    this.beginDuration = const Duration(milliseconds: 250),
    this.offsetDuration = const Duration(milliseconds: 500),
    this.opacityDuration = const Duration(milliseconds: 50),
    this.callback,
    this.period = 0.8,
  });

  @override
  _ReboundTranslationAnimState createState() => _ReboundTranslationAnimState();
}

class _ReboundTranslationAnimState extends State<ReboundTranslationAnim> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    _sequenceAnim = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: widget.beginOffset, end: Offset.zero),
          from: widget.beginDuration,
          to: widget.beginDuration + widget.offsetDuration,
          tag: 'offset',
          curve: ElasticOutCurve(widget.period),
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1.0),
          from: widget.beginDuration,
          to: widget.beginDuration + widget.opacityDuration,
          tag: 'opacity',
          curve: Curves.ease,
        )
        .animate(_controller);

    _controller.forward();

    if (widget.callback != null)
      _controller.addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          widget.callback!();
        }
      });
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
        offset: _sequenceAnim['offset'].value,
        child: Opacity(
          opacity: _sequenceAnim['opacity'].value,
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}
