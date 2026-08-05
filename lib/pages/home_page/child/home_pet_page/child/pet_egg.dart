import 'dart:math';

import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

class PetEgg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null ? SizedBox.shrink() : _Egg(image),
      selector: (_, model) {
        // if (model.isComplete != false) return null;

        if (model.level < petLevelSplit) {
          return R.assetsImagesPetEgg;
        } else {
          return R.assetsImagesPetEggSplit;
        }
      },
    );
  }
}

class _Egg extends StatefulWidget {
  final String image;

  _Egg(this.image);

  @override
  __EggState createState() => __EggState();
}

class __EggState extends State<_Egg> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   Animation _rotateAnim;
late   HomeModel _homeModel;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(vsync: this);

    double angle1 = 20 * pi / 180 / 2;
    double angle2 = 15 * pi / 180 / 2;

    var duration = Duration(milliseconds: 250);

    var _sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<double>(begin: 0, end: -angle1),
          from: Duration.zero,
          to: duration,
          tag: 'rotate',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: -angle1, end: angle1),
          from: duration,
          to: duration * 3,
          tag: 'rotate',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: angle1, end: -angle2),
          from: duration * 3,
          to: duration * 5,
          tag: 'rotate',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: -angle2, end: angle2),
          from: duration * 5,
          to: duration * 7,
          tag: 'rotate',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<double>(begin: angle2, end: 0),
          from: duration * 7,
          to: duration * 9,
          tag: 'rotate',
          curve: Curves.ease,
        )
        .animate(_controller);

    _rotateAnim = _sequenceAnimation['rotate'];

    _homeModel = Provider.of<HomeModel>(context, listen: false)..setEggController(_controller);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _homeModel.setEggController(null!);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.rotate(
        angle: _rotateAnim?.value,
        alignment: Alignment(0, 0.5),
        child: child,
      ),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Positioned(
            bottom: 55.tws_1_5,
            child: Image.asset(
              R.assetsImagesIcPetShadow,
              width: 122.tws_1_5 * 1.4,
            ),
          ),
          Image.asset(
            widget.image,
            width: 360.tws_1_5,
            height: 360.tws_1_5,
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
          ),
        ],
      ),
    );
  }
}
