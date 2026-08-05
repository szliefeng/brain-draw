import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CompleteFailure extends StatefulWidget {
  @override
  _CompleteFailureState createState() => _CompleteFailureState();
}

class _CompleteFailureState extends State<CompleteFailure> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   SequenceAnimation _sequenceAnimation;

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
        Align(
          alignment: Alignment.bottomCenter,
          child: AnimatedBuilder(
            animation: _controller,
            builder: (_, child) => Transform.translate(
              offset: _sequenceAnimation['offset'].value,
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
                image: DecorationImage(image: AssetImage(R.assetsImagesImgDetectiveBg)),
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
        ),
      ],
    );
  }

  Widget _content() {
    return Column(
      children: <Widget>[
        Container(height: 10.w),
        Container(
          height: 52.w,
          alignment: Alignment.center,
          child: Text(
            S.of(context).got_the_wrong_man,
            style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
          ),
        ),
        AdShowPointWidget(
          adType: '激励',
          adPosition: '道具_大侦探再试一次',
          child: InkWell(
            onTap: () => Provider.of<DetectiveModel>(context, listen: false).logic.onTryAgain(_controller),
            child: Container(
              width: 177.7.w,
              height: 71.w,
              decoration: BoxDecoration(
                image: DecorationImage(image: AssetImage(R.assetsImagesDetectiveTryAgain)),
              ),
              alignment: Alignment(0, 0.1),
              child: StrokeTextWidget(
                text: S.of(context).try_again,
                fontSize: 22.sp,
              ),
            ),
          ),
        ),
        InkWell(
          onTap: () => Provider.of<DetectiveModel>(context, listen: false).logic.onRestart(_controller),
          child: Container(
            width: 175.w,
            height: 68.w,
            decoration: BoxDecoration(
              image: DecorationImage(image: AssetImage(R.assetsImagesDetectiveRestart)),
            ),
            alignment: Alignment.center,
            child: StrokeTextWidget(
              text: S.of(context).restart,
              fontSize: 22.sp,
            ),
          ),
        ),
      ],
    );
  }
}
