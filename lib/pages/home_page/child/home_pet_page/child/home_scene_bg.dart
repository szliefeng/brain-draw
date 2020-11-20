import 'dart:ui';

import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSceneBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetScaleAnim(
      tween: Tween(begin: 1, end: 1 / 0.81),
      child: Selector<HomeSceneModel, String>(
        builder: (_, image, child) => FittedBox(
          // fit: BoxFit.cover,
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Image.asset(
              image,
              key: ValueKey(image),
              fit: BoxFit.cover,
            ),
          ),
        ),
        selector: (_, model) => model.scene.image,
      ),
    );
  }
}
