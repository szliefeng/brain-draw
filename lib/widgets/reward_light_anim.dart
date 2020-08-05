import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class RewardLightAnimGroup extends StatelessWidget {
  final int count;
  final Duration duration;
  final VoidCallback onComplete;
  final VoidCallback onUpdate;

  RewardLightAnimGroup({
    this.count = 2,
    this.duration = const Duration(milliseconds: 250),
    this.onComplete,
    this.onUpdate,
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
            if (onUpdate != null) onUpdate();
            if (index == count - 1 && onComplete != null) onComplete();
          },
        ),
      ),
    );
  }
}

class _RewardLightAnim extends StatefulWidget {
  final double imageWidth;
  final double imageHeight;
  final Duration scaleDuration;
  final Duration translateDuration;
  final VoidCallback onComplete;
  final Duration delayDuration;

  _RewardLightAnim({
    this.imageWidth = 235,
    this.imageHeight = 235,
    this.scaleDuration = const Duration(milliseconds: 1000),
    this.delayDuration = Duration.zero,
    this.translateDuration = const Duration(milliseconds: 400),
    this.onComplete,
    Key key,
  }): super(key: key);

  @override
  __RewardLightAnimState createState() => __RewardLightAnimState();
}

class __RewardLightAnimState extends State<_RewardLightAnim> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed && widget.onComplete != null) widget.onComplete();
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      var screenSize = MediaQuery.of(context).size;
      var beginCenter = Offset(screenSize.width / 2, screenSize.height / 2);
      var targetCenter = Offset(screenSize.width - 85 + 37.5 / 2, MediaQuery.of(context).padding.top + 12 + 37.5 / 2);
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
    return Stack(
      children: <Widget>[
        Center(
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, child) {
              if (_sequenceAnimation == null) return SizedBox.shrink();

              return Transform.translate(
                offset: _sequenceAnimation['offset'].value,
                child: Transform.scale(
                  scale: _sequenceAnimation['scale'].value,
                  child: child,
                ),
              );
            },
            child: Image.asset(
              R.assetsImagesRewardLight,
              width: widget.imageWidth,
              height: widget.imageHeight,
            ),
          ),
        )
      ],
    );
  }
}
