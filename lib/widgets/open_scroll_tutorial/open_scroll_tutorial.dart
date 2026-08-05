import 'dart:async';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

import 'child/scroll_content.dart';

class OpenScrollTutorial extends StatefulWidget {
  final GlobalKey? targetKey;
  final VoidCallback? onNext;
  final String? title;
  final GameProfileBean? gameProfileBean;

  OpenScrollTutorial({this.targetKey, this.onNext, this.title, this.gameProfileBean});

  @override
  _OpenScrollTutorialState createState() => _OpenScrollTutorialState();
}

class _OpenScrollTutorialState extends State<OpenScrollTutorial> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;
  GlobalKey _scrollKey = GlobalKey();
late   Animation _offsetAnim;
late   Animation _openAnim;
late   Animation _allOpacityAnim;
late   Animation _allScaleAnim;
late   Animation _lockOpacityAnim;
late   Timer _timer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      int time = 0;
      var builder = SequenceAnimationBuilder().addAnimatable(
        animatable: Tween<Offset>(begin: Offset(0, -50.tws_1_5), end: Offset.zero),
        from: Duration.zero,
        to: Duration(milliseconds: time + 500),
        tag: 'offset',
        curve: Curves.elasticOut,
      );

      time += 500;

      builder.addAnimatable(
        animatable: Tween<double>(begin: 0, end: 1.0),
        from: Duration(milliseconds: time),
        to: Duration(milliseconds: time + 500),
        tag: 'open',
        curve: Curves.ease,
      ).addAnimatable(
        animatable: Tween<double>(begin: 1.0, end: 0),
        from: Duration(milliseconds: time),
        to: Duration(milliseconds: time + 100),
        tag: 'lock_opacity',
        curve: Curves.ease,
      );

      time += 500;

      //展开之后停一会
      time += 200;

      RenderBox renderBox = widget.targetKey!.currentContext!.findRenderObject() as RenderBox;
      RenderBox scrollRenderBox = _scrollKey.currentContext!.findRenderObject() as RenderBox;
      var center = renderBox.size.center(Offset.zero);
      var endOffset = renderBox.localToGlobal(Offset.zero) + center - scrollRenderBox.localToGlobal(Offset.zero);

      builder
          .addAnimatable(
            animatable: Tween<Offset>(begin: Offset.zero, end: endOffset),
            from: Duration(milliseconds: time),
            to: Duration(milliseconds: time + 500),
            tag: 'offset',
            curve: Curves.ease,
          )
          .addAnimatable(
            animatable: Tween<double>(begin: 1.0, end: 0),
            from: Duration(milliseconds: time),
            to: Duration(milliseconds: time + 500),
            tag: 'all_opacity',
            curve: Curves.ease,
          )
          .addAnimatable(
            animatable: Tween<double>(begin: 1.0, end: 0),
            from: Duration(milliseconds: time),
            to: Duration(milliseconds: time + 500),
            tag: 'all_scale',
            curve: Curves.ease,
          );

      time += 500;

      _sequenceAnimation = builder.animate(_controller);

      setState(() {
        _offsetAnim = _sequenceAnimation['offset'];
        _openAnim = _sequenceAnimation['open'];
        _allOpacityAnim = _sequenceAnimation['all_opacity'];
        _allScaleAnim = _sequenceAnimation['all_scale'];
        _lockOpacityAnim = _sequenceAnimation['lock_opacity'];
      });

      _controller.forward();

      _timer = Timer(Duration(milliseconds: time - 200), () => widget.onNext?.call());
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
    return Container(
      width: ScreenUtil().screenWidth,
      height: ScreenUtil().screenHeight,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (_, child) => Transform.translate(
              offset: _offsetAnim?.value ?? Offset.zero,
              child: Opacity(
                opacity: _allOpacityAnim?.value ?? 1.0,
                child: Transform.scale(
                  scale: _allScaleAnim?.value ?? 1.0,
                  alignment: Alignment.topLeft,
                  child: child,
                ),
              ),
            ),
            child: OpenScrollContent(
              key: _scrollKey,
              openAnim: _openAnim,
              lockAnim: _lockOpacityAnim,
              title: widget.title,
              gameProfileBean: widget.gameProfileBean,
            ),
          ),
        ],
      ),
    );
  }
}
