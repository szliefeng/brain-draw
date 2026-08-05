import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteSuccess extends StatefulWidget {
  @override
  _CompleteSuccessState createState() => _CompleteSuccessState();
}

class _CompleteSuccessState extends State<CompleteSuccess> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;
late   Timer _timer;

  final double _scale = 1.08;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, _scale * MediaQueryData.fromWindow(window).size.height / 3), end: Offset.zero),
          from: Duration.zero,
          to: const Duration(milliseconds: 500),
          tag: 'offset',
          curve: Curves.ease,
        )
        .animate(_controller);

    _controller.forward();

    //模拟盖章动画完成后，
    _timer = Timer(const Duration(milliseconds: 2000), () {
      _controller?.reverse();

      _timer = Timer(const Duration(milliseconds: 500), () {
        Provider.of<PeopleChooseModel>(context, listen: false).logic.onStartJail();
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
    return Stack(
      children: <Widget>[
        Align(
          alignment: Alignment.bottomCenter,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, child) => Transform.translate(
              offset: _sequenceAnimation['offset']?.value,
              child: child,
            ),
            child: _contentBox(),
          ),
        ),
      ],
    );
  }

  Widget _contentBox() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Container(
          height: MediaQueryData.fromWindow(window).size.height / 3,
          width: double.infinity,
          alignment: Alignment.bottomCenter,
          child: AspectRatio(
            aspectRatio: 1080 / 647,
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(R.assetsImagesImgDetectiveSuccessBg)),
              ),
              child: _content(),
            ),
          ),
        ),
        TmpAdMobBanner(),
        Selector<AdMobModel, bool>(
          builder: (_, isBanner, child) => SizedBox(
            height: isBanner ? MediaQuery.of(context).padding.bottom : 0,
          ),
          selector: (_, model) => model.isBanner,
        )
      ],
    );
  }

  Widget _content(){
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Positioned(
          top: 10.w,
          child: Text(
            S.of(context).guilty,
            style: TextStyle(color: HexColor('#DE5C54'), fontSize: 40.sp, fontFamily: 'baloob'),
          ),
        ),
      ],
    );
  }
}
