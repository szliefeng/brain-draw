import 'dart:ui';

import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class HomeSceneBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetScaleAnim(
      tween: Tween(begin: 1, end: 1 / 0.81),
      child: FittedBox(
        fit: Device.get().isTablet ? BoxFit.fitHeight : BoxFit.fitWidth,
        child: Selector<HomeSceneModel, String>(
          builder: (_, image, child) => AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Transform.scale(
              key: ValueKey(image),
              scale: Device.get().isTablet ? 21 / 16 : 4 / 3,
              // child: Image.asset(image),
              child: Container(
                width: 480.tws_2,
                height: 840.tws_2,
                child: FlareActor(
                  'assets/animations/home_scene.flr',
                  animation: '1',
                  fit: BoxFit.fill,
                  shouldClip: false,
                  antialias: false,
                ),
              ),
            ),
          ),
          selector: (_, model) => model.scene.image,
        ),
      ),
    );
  }
}
