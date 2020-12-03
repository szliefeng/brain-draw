import 'dart:ui';

import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class HomeSceneFore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 360.tws_2,
      child: HomePetScaleAnim(
        tween: Tween(begin: 1, end: 1 / 0.81),
        child: Selector<HomeSceneModel, bool>(
          builder: (_, showFish, child) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: !showFish
                ? SizedBox.shrink()
                : Transform.scale(
              key: ValueKey(showFish),
              scale: Device.get().isTablet ? 21 / 16 : 4 / 3,
              child: Stack(
                alignment: Alignment.center,
                children: <Widget>[
                  if (showFish) Device.get().isTablet ? _FishTablet() : _Fish(),
                ],
              ),
            ),
          ),
          selector: (_, model) => model.scene.showFish,
        ),
      ),
    );
  }
}

class _Fish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var width = 235.tws_2 * 0.81;
    var height = 128.tws_2 * 0.81;

    return Transform.translate(
      offset: Offset(width / 2 - 40.tws_2, height / 2 + 45.tws_2),
      child: Container(
        width: width,
        height: height,
        child: FlareActor(
          'assets/animations/fish.flr',
          animation: '1',
          fit: BoxFit.fitWidth,
          shouldClip: false,
          antialias: false,
        ),
      ),
    );
  }
}

class _FishTablet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var width = 235.ths_2 * 0.81;
    var height = 128.ths_2 * 0.81;

    return Transform.translate(
      offset: Offset(width / 2 - 40.ths_2, height / 2 + 45.ths_2),
      child: Container(
        width: width,
        height: height,
        child: FlareActor(
          'assets/animations/fish.flr',
          animation: '1',
          fit: BoxFit.fitWidth,
          shouldClip: false,
          antialias: false,
        ),
      ),
    );
  }
}
