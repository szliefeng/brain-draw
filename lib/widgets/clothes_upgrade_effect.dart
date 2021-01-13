import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

class ClothesUpgradeEffect extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      builder: (_, isShow, child) => isShow ? _ClothesUpgradeEffect() : SizedBox.shrink(),
      selector: (_, model) => model.isShowClothesUpgradeEffect,
    );
  }
}

class _ClothesUpgradeEffect extends StatefulWidget {
  @override
  __ClothesUpgradeEffectState createState() => __ClothesUpgradeEffectState();
}

class __ClothesUpgradeEffectState extends State<_ClothesUpgradeEffect> with SingleTickerProviderStateMixin {
  AnimationController _controller;
  SequenceAnimation _sequenceAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    int time = 0;
    var sequence = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1.0),
          from: Duration.zero,
          to: Duration(milliseconds: time + 250),
          tag: 'scale',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: 1.0),
          from: Duration.zero,
          to: Duration(milliseconds: time + 250),
          tag: 'scale_icon',
        );

    time += 250;

    for (int i = 0; i < 4; i++) {
      sequence.addAnimatable(
        animatable: Tween<double>(begin: 1.0, end: 1.2),
        from: Duration(milliseconds: time),
        to: Duration(milliseconds: time + 250),
        tag: 'scale',
      );

      time += 250;

      sequence.addAnimatable(
        animatable: Tween<double>(begin: 1.2, end: 1.0),
        from: Duration(milliseconds: time),
        to: Duration(milliseconds: time + 250),
        tag: 'scale',
      );

      time += 250;
    }

    sequence
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 0),
          from: Duration(milliseconds: time),
          to: Duration(milliseconds: time + 250),
          tag: 'scale',
        )
        .addAnimatable(
          animatable: Tween<double>(begin: 1.0, end: 0),
          from: Duration(milliseconds: time),
          to: Duration(milliseconds: time + 250),
          tag: 'scale_icon',
        );

    _sequenceAnimation = sequence.animate(_controller);

    var model = Provider.of<PetModel>(context, listen: false);

    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        model?.logic?.clothesUpgradeEffectComplete();
      }
    });

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 143.w,
      height: 108.w,
      child: Stack(
        overflow: Overflow.visible,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (_, child) => Transform.scale(
              scale: _sequenceAnimation['scale'].value,
              child: child,
            ),
            child: _Bg(),
          ),
          Align(
            alignment: Alignment(-0.15, -0.1),
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, child) => Transform.scale(
                scale: _sequenceAnimation['scale_icon'].value,
                child: child,
              ),
              child: _Icon(),
            ),
          ),
        ],
      ),
    );
  }
}

class _Bg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesClothesUpgradeEffectBg,
      width: 143.w,
      height: 108.w,
    );
  }
}

class _Icon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32.w,
      height: 29.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesClothesUpgradeEffectIcon)),
      ),
      alignment: Alignment(0, 0.5),
      child: Selector<PetModel, int>(
        builder: (_, level, child) => StrokeTextWidget(
          text: '$level',
          fontSize: 14.sp,
          strokeWidth: 3.w,
        ),
        selector: (_, model) => model.upgradeClothesLevel,
      ),
    );
  }
}
