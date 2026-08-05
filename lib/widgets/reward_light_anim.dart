import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'dart:ui';

class RewardLightAnimGroup extends StatelessWidget {
  final int count;
  final Duration duration;
  final VoidCallback? onComplete;
  final VoidCallback? onUpdate;
  final bool? isHideBag;

  RewardLightAnimGroup({
    this.count = 2,
    this.duration = const Duration(milliseconds: 250),
    this.onComplete,
    this.onUpdate,
    this.isHideBag = false,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: List.generate(
        count,
        (index) => _RewardLightAnim(
          key: ValueKey(index),
          delayDuration: duration * index,
          onComplete: () {
            if (onUpdate != null) onUpdate!();
            if (index == count - 1 && onComplete != null) onComplete!();
          },
          isHideBag: isHideBag,
        ),
      ).reversed.toList(),
    );
  }
}

class _RewardLightAnim extends StatefulWidget {
  final Duration scaleDuration;
  final Duration translateDuration;
  final VoidCallback? onComplete;
  final Duration delayDuration;
  final bool? isHideBag;

  _RewardLightAnim({
    this.scaleDuration = const Duration(milliseconds: 1000),
    this.delayDuration = Duration.zero,
    this.translateDuration = const Duration(milliseconds: 400),
    this.onComplete,
    this.isHideBag,
    Key? key,
  }) : super(key: key);

  @override
  __RewardLightAnimState createState() => __RewardLightAnimState();
}

class __RewardLightAnimState extends State<_RewardLightAnim> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
  SequenceAnimation? _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && widget.onComplete != null) widget.onComplete!();
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      RenderBox renderBox = context.findRenderObject() as RenderBox;
      var point = renderBox.localToGlobal(Offset.zero);
      var beginCenter = Offset(point.dx + ((widget.isHideBag ?? false) ? 235 / 2.0 : 0), point.dy + ((widget.isHideBag ?? false) ? 235 / 2.0 : 0));
      var targetCenter = Offset(MediaQuery.of(context).size.width - 14 - 9 - 34 / 2, MediaQueryData.fromWindow(window).padding.top + 18 + 37 / 2);

      debugPrint('target: $targetCenter');

      var offset = targetCenter - beginCenter;

      _sequenceAnimation = SequenceAnimationBuilder()
          //放大
          .addAnimatable(
            animatable: Tween<double>(begin: 0, end: 1.0),
            from: Duration.zero,
            to: widget.scaleDuration,
            tag: 'scale',
            curve: Curves.elasticOut,
          )
          .addAnimatable(
            animatable: Tween<Offset>(begin: Offset.zero, end: Offset.zero),
            from: Duration.zero,
            to: widget.scaleDuration,
            tag: 'offset',
          )
          //延时
          .addAnimatable(
            animatable: Tween<double>(begin: 1.0, end: 1.0),
            from: widget.scaleDuration,
            to: widget.scaleDuration + widget.delayDuration,
            tag: 'scale',
          )
          .addAnimatable(
            animatable: Tween<Offset>(begin: Offset.zero, end: Offset.zero),
            from: widget.scaleDuration,
            to: widget.scaleDuration + widget.delayDuration,
            tag: 'offset',
          )
          //缩小 位移
          .addAnimatable(
            animatable: Tween<double>(begin: 1.0, end: 0),
            from: widget.delayDuration + widget.scaleDuration,
            to: widget.delayDuration + widget.scaleDuration + widget.translateDuration,
            tag: 'scale',
            curve: Curves.ease,
          )
          .addAnimatable(
            animatable: Tween<Offset>(begin: Offset.zero, end: offset),
            from: widget.delayDuration + widget.scaleDuration,
            to: widget.delayDuration + widget.scaleDuration + widget.translateDuration,
            tag: 'offset',
            curve: Curves.ease,
          )
          .animate(_controller);

      _controller.forward();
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
      builder: (_, child) {
        if (_sequenceAnimation == null) return SizedBox.shrink();

        return Transform.translate(
          offset: _sequenceAnimation!['offset'].value,
          child: Transform.scale(
            scale: _sequenceAnimation!['scale'].value,
            child: child,
          ),
        );
      },
      child: Image.asset(
        R.assetsImagesRewardLight,
        width: 235,
        height: 235,
      ),
    );
  }
}
