import 'dart:ui';

import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';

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
              scale: Device.get().isTablet ? 168 / 128 : 4 / 3,
              child: Image.asset(image),
            ),
          ),
          selector: (_, model) => model.scene.image,
        ),
      ),
    );
  }
}
