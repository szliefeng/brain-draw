import 'dart:ui';

import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomeSceneFore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetScaleAnim(
      tween: Tween(begin: 1, end: 1 / 0.81),
      child: FittedBox(
        fit: Device.get().isTablet ? BoxFit.fitHeight : BoxFit.fitWidth,
        child: Selector<HomeSceneModel, bool>(
          builder: (_, showFish, child) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: !showFish
                ? SizedBox.shrink()
                : Transform.scale(
                    key: ValueKey(showFish),
                    scale: Device.get().isTablet ? 168 / 128 : 4 / 3,
                    child: Stack(
                      children: <Widget>[
                        Image.asset(R.assetsImagesSceneTemp),
                        if (showFish)
                          Positioned(
                            left: 340.w,
                            top: 900.w,
                            child: _Fish(),
                          ),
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
    return Container(
      width: 470.w,
      height: 256.w,
      child: FlareActor(
        'assets/animations/fish.flr',
        animation: '1',
        fit: BoxFit.fitWidth,
        shouldClip: false,
      ),
    );
  }
}
