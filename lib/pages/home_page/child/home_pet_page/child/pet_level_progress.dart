import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:flutter_screenutil/size_extension.dart';

class PetLevelProgress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<PetModel, HomeModel, bool>(
      builder: (_, show, child) => show == true ? _PetLevelProgress() : SizedBox.shrink(),
      selector: (_, model, homeModel) => (model.isComplete != true) && homeModel.page == PAGE_PET,
    );
  }
}

class _PetLevelProgress extends StatefulWidget {
  @override
  __PetLevelProgressState createState() => __PetLevelProgressState();
}

class __PetLevelProgressState extends State<_PetLevelProgress> with SingleTickerProviderStateMixin, RouteAware, RouteObserverMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this);

    _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1.0),
          from: Duration.zero,
          to: const Duration(milliseconds: 500),
          tag: 'scale',
          curve: ElasticOutCurve(0.8),
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 1.0),
          from: const Duration(milliseconds: 500),
          to: const Duration(milliseconds: 4750),
          tag: 'scale',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 0),
          from: const Duration(milliseconds: 4750),
          to: const Duration(milliseconds: 5000),
          tag: 'scale',
          curve: Curves.easeInCubic,
        )
        .animate(_controller);

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _startAnimation();
    });
  }

  @override
  void didPopNext() {
    _startAnimation();
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Future _startAnimation() async {
    var spUtil = await SpUtil.instance;
    var upgradeGuide = spUtil.getBool(SharedPreferencesKeys.showUpgradeGuide) ?? false;
    var clothesGuide = spUtil.getBool(SharedPreferencesKeys.showClothesGuide) ?? false;
    if (upgradeGuide && clothesGuide) {
      _controller?.forward(from: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.scale(
        scale: _sequenceAnimation['scale']?.value ?? 0,
        alignment: Alignment(0, 2),
        child: child,
      ),
      child: Container(
        width: 190.w,
        // height: 78,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcPetLevelProgressBg), fit: BoxFit.fill),
        ),
        padding: EdgeInsets.only(bottom: 19.5.w),
        child: Selector<PetModel, int>(
          builder: (_, level, child) => Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              _TipText(level: petCompleteLevel - level),
              _ProgressBar(
                percent: level / petCompleteLevel,
              ),
            ],
          ),
          selector: (_, model) => model.level,
        ),
      ),
    );
  }
}

class _TipText extends StatelessWidget {
  final int level;

  _TipText({this.level});

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: 30.w),
      padding: EdgeInsets.all(2.w),
      alignment: Alignment(0, 0.2),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(text: S.of(context).notification_pass),
            TextSpan(text: ' $level ', style: TextStyle(color: HexColor('#F0504D'))),
            TextSpan(text: S.of(context).notification_more_levels),
          ],
          style: TextStyle(color: Colors.black, fontSize: 10.sp, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}

class _ProgressBar extends StatelessWidget {
  final double percent;

  _ProgressBar({this.percent = 0});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180.w,
      height: 18.w,
      child: Stack(
        children: <Widget>[
          Container(
            decoration: BoxDecoration(
              color: HexColor('#C7AE5A'),
              border: Border.all(width: 2.w),
              borderRadius: BorderRadius.circular(11.w),
            ),
          ),
          FractionallySizedBox(
            widthFactor: percent,
            child: Container(
              decoration: BoxDecoration(
                color: HexColor('#F7CC4D'),
                border: Border.all(width: 2.w),
                borderRadius: BorderRadius.circular(11),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
