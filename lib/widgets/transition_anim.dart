import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/typer_text.dart';

void showTransitionAnim(BuildContext context, List<String> text, VoidCallback onNext) {
  late OverlayEntry overlayEntry;
  overlayEntry = OverlayEntry(
    builder: (_) => TransitionAnim(
      text: text,
      forwardComplete: onNext,
      dismiss: () => overlayEntry.remove(),
    ),
  );

  Overlay.of(context).insert(overlayEntry);
}

class TransitionAnim extends StatefulWidget {
  final List<String> text;

  final Duration bgShowDuration;
  final Duration contentDelayShowDuration;
  final Duration contentShowDuration;
  final Duration dismissDuration;
  final Duration showTextDuration;

  final VoidCallback? forwardComplete;
  final VoidCallback? dismiss;

  TransitionAnim({
    required this.text,
    this.bgShowDuration = const Duration(milliseconds: 250),
    this.contentDelayShowDuration = const Duration(milliseconds: 250),
    this.contentShowDuration = const Duration(milliseconds: 250),
    this.dismissDuration = const Duration(milliseconds: 500),
    this.showTextDuration = const Duration(milliseconds: 2000),
    this.forwardComplete,
    this.dismiss,
  });

  @override
  _TransitionAnimState createState() => _TransitionAnimState();
}

class _TransitionAnimState extends State<TransitionAnim> with TickerProviderStateMixin {
late   AnimationController? _forwardController;
late   AnimationController? _reversController;

late   Animation _bgOpacityAnim;
late   Animation _contentOpacityAnim;

late   Timer _timer;

  @override
  void initState() {
    super.initState();

    _forwardController = AnimationController(vsync: this);
    _reversController = AnimationController(vsync: this);

    var forwardSequence = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1.0),
          from: Duration.zero,
          to: widget.bgShowDuration,
          tag: 'bg_opacity',
        )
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
        .animate(_forwardController!);

    _forwardController!.addStatusListener!((status) {
      if (status == AnimationStatus.completed) {
        if (widget.forwardComplete != null) widget.forwardComplete!();

        // _delayDismiss();
      }
    });

    _bgOpacityAnim = forwardSequence['bg_opacity'];
    _contentOpacityAnim = forwardSequence['content_opacity'];

    var reverseSequence = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 0),
          from: Duration.zero,
          to: widget.dismissDuration,
          tag: 'opacity',
        )
        .animate(_reversController!);

    _reversController!.addStatusListener!((status) {
      if (status == AnimationStatus.forward) {
        setState(() {
          _bgOpacityAnim = reverseSequence['opacity'];
          _contentOpacityAnim = reverseSequence['opacity'];
        });
      } else if (status == AnimationStatus.completed) {
        if (widget.dismiss != null) widget.dismiss!();
      }
    });

    _forwardController!.forward!();
  }

  void _delayDismiss() {
    // _timer = Timer(widget.showTextDuration, () => _reversController.forward());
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
            AnimatedBuilder(
              animation: _bgOpacityAnim,
              builder: (_, child) => Opacity(
                opacity: _bgOpacityAnim.value,
                child: child,
              ),
              child: _bg(),
            ),
            Align(
              alignment: Alignment.center,
              child: AnimatedBuilder(
                animation: _contentOpacityAnim,
                builder: (_, child) => Opacity(
                  opacity: _contentOpacityAnim.value,
                  child: child,
                ),
                child: _content(),
              ),
            ),
            Align(
              alignment: Alignment(0.8, 0.8),
              child: AnimatedBuilder(
                animation: _contentOpacityAnim,
                builder: (_, child) => Opacity(
                  opacity: _contentOpacityAnim.value,
                  child: child,
                ),
                child: _skip(),
              ),
            )
          ],
        ));
  }

  Widget _bg() {
    return Container(
      color: Colors.black,
    );
  }

  Widget _skip() {
    return InkWell(
      onTap: (){
        _delayDismiss();
      },
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      child: Padding(
          padding: EdgeInsets.all(16),
          child: Text(
            S.of(context).skip,
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.sp_1_5,
              fontWeight: FontWeight.bold
            ),
          )),
    );
  }

  Widget _content() {
    Widget child;

    child = TyperText(
      text: widget.text,
      textStyle: TextStyle(color: Colors.white, fontSize: 16.sp_1_5, fontWeight: FontWeight.bold),
      textAlign: TextAlign.center,
      onFinished: _delayDismiss,
      isRepeatingAnimation: false,
      speed: Duration(milliseconds: 150),
    );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 60),
      child: child,
    );
  }
}
