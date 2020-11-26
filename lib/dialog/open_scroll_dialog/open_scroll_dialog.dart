import 'dart:async';

import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter_screenutil/size_extension.dart';

import 'child/scroll_content.dart';

Future showOpenScrollDialog(BuildContext context, {VoidCallback onNext}) async {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_open_scroll',
    barrierColor: Colors.black.withOpacity(0.76),
    builder: (_) => _OpenScrollDialog(onNext),
  );
}

class _OpenScrollDialog extends StatefulWidget {
  final VoidCallback onNext;

  _OpenScrollDialog(this.onNext);

  @override
  __OpenScrollDialogState createState() => __OpenScrollDialogState();
}

class __OpenScrollDialogState extends State<_OpenScrollDialog> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;
  GlobalKey _targetKey = GlobalKey();
  GlobalKey _scrollKey = GlobalKey();
  Animation _offsetAnim;
  Animation _openAnim;
  Animation _allOpacityAnim;
  Animation _allScaleAnim;
  Timer _timer;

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
      );

      time += 500;

      //展开之后停一会
      time += 200;

      RenderBox renderBox = _targetKey.currentContext.findRenderObject();
      RenderBox scrollRenderBox = _scrollKey.currentContext.findRenderObject();
      var center = renderBox.size.center(Offset.zero);
      var endOffset = renderBox.localToGlobal(Offset.zero) + center - scrollRenderBox.localToGlobal(Offset.zero);

      debugPrint('endOffset: $endOffset');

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
      });

      _controller.forward();

      _timer = Timer(Duration(milliseconds: time - 200), ()=> widget.onNext?.call());

      _controller.addStatusListener((status) {
        if(status == AnimationStatus.completed) {
          Navigator.pop(context);
        }
      });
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
    return WillPopScope(
        child: BaseDialog(
          child: Container(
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
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: _HomeBottomTab(targetKey: _targetKey),
                ),
              ],
            ),
          ),
        ),
        onWillPop: () async => false);
  }
}

class _HomeBottomTab extends StatelessWidget {
  final GlobalKey targetKey;

  _HomeBottomTab({this.targetKey});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: <Widget>[
            _Tab(),
            _Tab(key: targetKey),
            _Tab(),
          ],
        ),
        SizedBox(height: 9.tws_1_5),
        TmpAdMobBanner(),
      ],
    );
  }
}

class _Tab extends StatelessWidget {
  _Tab({Key key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 72.w,
      height: 69.w,
    );
  }
}
