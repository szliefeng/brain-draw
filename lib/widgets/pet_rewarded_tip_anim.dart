import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class PetRewardedTipAnim extends StatefulWidget {
  final Widget child;
  final Alignment alignment;
  final VoidCallback onDismiss;

  PetRewardedTipAnim({
    required this.child,
    required this.alignment,
    required this.onDismiss,
  });

  @override
  _PetRewardedTipAnimState createState() => _PetRewardedTipAnimState();
}

class _PetRewardedTipAnimState extends State<PetRewardedTipAnim> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1),
          from: Duration.zero,
          to: const Duration(milliseconds: 500),
          tag: 'scale',
          curve: ElasticOutCurve(1.0),
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 0),
          from: const Duration(milliseconds: 2500),
          to: const Duration(milliseconds: 3000),
          tag: 'scale',
          curve: Curves.easeInBack,
        )
        .animate(_controller);

    _controller.forward();

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.dismissed) {
        widget.onDismiss();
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
      builder: (_, child) => Transform.scale(
        scale: _sequenceAnimation['scale'].value,
        alignment: widget.alignment,
        child: child,
      ),
      child: widget.child,
    );
  }
}
