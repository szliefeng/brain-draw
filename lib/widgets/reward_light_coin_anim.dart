import 'dart:async';

import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'dart:ui';

import 'package:native_color/native_color.dart';

class RewardLightCoinAnim extends StatefulWidget {
  final int light;
  final int coin;
  final Duration translateDuration;
  final Duration stayDuration;
  final VoidCallback onComplete;
  final double offsetY;

  RewardLightCoinAnim({
    int light,
    int coin,
    this.translateDuration = const Duration(milliseconds: 1000),
    this.stayDuration = const Duration(milliseconds: 2000),
    this.onComplete,
    this.offsetY = 50,
    Key key,
  })  : this.light = light ?? 0,
        this.coin = coin ?? 0,
        super(key: key);

  @override
  _RewardLightCoinAnimState createState() => _RewardLightCoinAnimState();
}

class _RewardLightCoinAnimState extends State<RewardLightCoinAnim> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;
  Timer _timer;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    // _controller.addStatusListener((status) {
    //   if (status == AnimationStatus.completed && widget.onComplete != null) widget.onComplete();
    // });

    _sequenceAnimation = SequenceAnimationBuilder()
        // 显示
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, widget.offsetY), end: Offset.zero),
          from: Duration.zero,
          to: widget.translateDuration,
          tag: 'offset',
          curve: Curves.elasticOut,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1),
          from: Duration.zero,
          to: widget.translateDuration ~/ 4,
          tag: 'opacity',
          curve: Curves.ease,
        )
        // 消失
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, -widget.offsetY * 2)),
          from: widget.translateDuration + widget.stayDuration,
          to: widget.translateDuration + widget.stayDuration + widget.translateDuration ~/ 2,
          tag: 'offset',
          curve: Curves.easeInBack,
        )
        // .addAnimatable(
        //   animatable: Tween<double>(begin: 1, end: 0),
        //   from: widget.translateDuration + widget.stayDuration + widget.translateDuration * 0.3,
        //   to: widget.translateDuration + widget.stayDuration + widget.translateDuration ~/ 2,
        //   tag: 'opacity',
        //   curve: Curves.ease,
        // )
        .animate(_controller);

    _controller.forward();

    // 提前关闭弹框
    _timer = Timer(_controller.duration - const Duration(milliseconds: 250), () {
      widget.onComplete?.call();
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
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) {
        if (_sequenceAnimation == null) return SizedBox.shrink();

        return Transform.translate(
          offset: _sequenceAnimation['offset'].value,
          child: Opacity(
            opacity: _sequenceAnimation['opacity'].value,
            child: child,
          ),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (widget.light > 0) _Item(image: R.assetsImagesIcLightReward, count: widget.light),
          if (widget.light > 0 && widget.coin > 0) SizedBox(height: convertTableWidth(context, 14)),
          if (widget.coin > 0) _Item(image: R.assetsImagesIcCoinReward, count: widget.coin),
        ],
      ),
    );
  }
}

class _Item extends StatelessWidget {
  final String image;
  final int count;

  _Item({@required this.image, @required this.count});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 296),
      height: convertTableWidth(context, 87),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.black.withOpacity(0),
            Colors.black.withOpacity(0.3),
            Colors.black.withOpacity(0.5),
            Colors.black.withOpacity(0.3),
            Colors.black.withOpacity(0),
          ],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Image.asset(
            image,
            width: convertTableWidth(context, 78),
          ),
          Transform.scale(
            scale: convertTabletScale(2),
            alignment: Alignment.centerLeft,
            child: Container(
              width: convertTableWidth(context, 80),
              child: Text(
                '+$count',
                style: TextStyle(color: HexColor('#FFCB20'), fontFamily: 'baloob', fontSize: 30),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
