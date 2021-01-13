import 'dart:async';

import 'package:animated_text_kit/animated_text_kit.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

void showStoryEndAnim(BuildContext context, List<String> image, VoidCallback onNext) {
  OverlayEntry overlayEntry;
  overlayEntry = OverlayEntry(
    builder: (_) => StoryEndAnim(
      image: image,
      forwardComplete: onNext,
      dismiss: () => overlayEntry.remove(),
    ),
  );

  Overlay.of(context).insert(overlayEntry);
}

class StoryEndAnim extends StatefulWidget {
  final List<String> image;

  final Duration contentDelayShowDuration;
  final Duration contentShowDuration;
  final Duration dismissDuration;
  final Duration imageShowDuration;
  final Duration switchImageDuration;

  final VoidCallback forwardComplete;
  final VoidCallback dismiss;

  StoryEndAnim({
    @required this.image,
    this.contentDelayShowDuration = const Duration(milliseconds: 250),
    this.contentShowDuration = const Duration(milliseconds: 250),
    this.dismissDuration = const Duration(milliseconds: 250),
    this.switchImageDuration = const Duration(milliseconds: 250),
    this.imageShowDuration = const Duration(milliseconds: 2000),
    this.forwardComplete,
    this.dismiss,
  });

  @override
  _StoryEndAnimState createState() => _StoryEndAnimState();
}

class _StoryEndAnimState extends State<StoryEndAnim> with TickerProviderStateMixin {
  AnimationController _forwardController;
  AnimationController _reversController;

  Animation _contentOpacityAnim;

  Timer _timer;

  int _count = 0;

  @override
  void initState() {
    super.initState();

    _forwardController = AnimationController(vsync: this);
    _reversController = AnimationController(vsync: this);

    var forwardSequence = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 0),
          from: Duration.zero,
          to: widget.contentDelayShowDuration,
          tag: 'content_opacity',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1.0),
          from: widget.contentDelayShowDuration,
          to: widget.contentDelayShowDuration + widget.contentShowDuration,
          tag: 'content_opacity',
        )
        .animate(_forwardController);

    _forwardController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (widget.forwardComplete != null) widget.forwardComplete();
      }
    });

    _contentOpacityAnim = forwardSequence['content_opacity'];

    var reverseSequence = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 0),
          from: Duration.zero,
          to: widget.dismissDuration,
          tag: 'opacity',
        )
        .animate(_reversController);

    _reversController.addStatusListener((status) {
      if (status == AnimationStatus.forward) {
        setState(() {
          _contentOpacityAnim = reverseSequence['opacity'];
        });
      } else if (status == AnimationStatus.completed) {
        if (widget.dismiss != null) widget.dismiss();
      }
    });

    _forwardController.forward();

    final switchImageTime = widget.switchImageDuration.inMilliseconds + widget.imageShowDuration.inMilliseconds;


    _timer = Timer.periodic(Duration(milliseconds: switchImageTime), (timer) {
      if (_count >= widget.image.length - 1) {
        _timer.cancel();
        _delayDismiss();
        return;
      }

      _count ++;
      setState(() {});
    });
  }

  void _delayDismiss() {
    _reversController?.forward();
  }

  @override
  void dispose() {
    _forwardController?.dispose();
    _reversController?.dispose();
    _timer?.cancel();
    _forwardController = null;
    _reversController = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
        type: MaterialType.transparency,
        child: Stack(
          children: <Widget>[
            Positioned.fill(child: Container(color: Colors.black)),
            Align(
              alignment: Alignment.center,
              child: AnimatedBuilder(
                animation: _contentOpacityAnim,
                builder: (_, child) => Opacity(
                  opacity: _contentOpacityAnim.value,
                  child: child,
                ),
                child: _EndImageAnim(image: widget.image[_count], switchImageDuration: widget.switchImageDuration),
              ),
            ),
          ],
        ));
  }
}

class _EndImageAnim extends StatelessWidget {

  const _EndImageAnim({this.image, this.switchImageDuration});

  final String image;

  final Duration switchImageDuration;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: switchImageDuration,
      reverseDuration: switchImageDuration,
      transitionBuilder: (child, animation) => FadeTransition(opacity: animation, child: child),
      child: Image.asset(image, key: ValueKey('$image')),
    );
  }
}
