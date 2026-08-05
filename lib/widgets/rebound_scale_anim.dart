import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

typedef InitAnim = Function(AnimationController controller);

class ReboundScaleAnim extends StatefulWidget {
  final Widget child;
  final Duration beginDuration;
  final Duration scaleDuration;
  final double period;
  final VoidCallback? callback;
  final InitAnim? initAnim;
  final bool autoPlay;
  final VoidCallback? dispose;

  ReboundScaleAnim({
    required this.child,
    this.beginDuration = const Duration(milliseconds: 250),
    this.scaleDuration = const Duration(milliseconds: 500),
    this.period = 0.8,
    this.callback,
    this.initAnim,
    this.autoPlay = true,
    this.dispose,
  });

  @override
  _ReboundScaleAnimState createState() => _ReboundScaleAnimState();
}

class _ReboundScaleAnimState extends State<ReboundScaleAnim> with SingleTickerProviderStateMixin {
late   AnimationController? _controller;
late   Animation<double> _scaleAnim;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    var sequenceAnim = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1),
          from: widget.beginDuration,
          to: widget.beginDuration + widget.scaleDuration,
          tag: 'scale',
          curve: ElasticOutCurve(widget.period),
        )
        .animate(_controller!);

    _scaleAnim = sequenceAnim['scale'] as Animation<double>;

    if (widget.autoPlay) _controller!.forward!();

    if (widget.initAnim != null) widget.initAnim!(_controller!);

    if (widget.callback != null)
      _controller!.addStatusListener!((status) {
        if (status == AnimationStatus.completed) {
          widget.callback!();
        }
      });
  }

  @override
  void dispose() {
    if (widget.dispose != null) widget.dispose!();
    _controller?.dispose();
    _controller = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _scaleAnim,
      builder: (_, child) => Transform.scale(
        scale: _scaleAnim.value,
        child: child,
      ),
      child: widget.child,
    );
  }
}
