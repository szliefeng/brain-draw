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
    return HomePetScaleAnim(
      tween: Tween(begin: 1, end: 1 / 0.81),
      child: FittedBox(
        fit: Device.get().isTablet ? BoxFit.fitHeight : BoxFit.fitWidth,
        child: Transform.scale(
          scale: Device.get().isTablet ? 21 / 16 : 4 / 3,
          child: Container(
            width: 480.tws_2,
            height: 840.tws_2,
            child: Stack(
              alignment: Alignment.topLeft,
              children: [
                _ScenePositioned(
                  left: 130.tws_2,
                  top: 400.tws_2,
                  child: _Fish(),
                ),
                // 奖励鸭子的提示框
                _ScenePositioned(
                  left: 194.tws_2,
                  top: 142.tws_2,
                  child: _TempContainer(),
                ),
                _ScenePositioned(
                  left: 18.tws_2,
                  top: 284.tws_2,
                  child: _TempContainer(),
                ),
                _ScenePositioned(
                  left: 205.tws_2,
                  top: 294.tws_2,
                  child: _TempContainer(),
                ),
                _ScenePositioned(
                  left: 8.tws_2,
                  top: 413.tws_2,
                  child: _TempContainer(),
                ),
                _ScenePositioned(
                  left: 200.tws_2,
                  top: 395.tws_2,
                  child: _TempContainer(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ScenePositioned extends StatelessWidget {
  // 使用360x640尺寸下的 top left    .tws_2
  final double top;
  final double left;
  final Widget child;

  _ScenePositioned({this.top, this.left, this.child});

  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(left + 60.tws_2, top + 100.tws_2),
      child: child,
    );
  }
}

class _Fish extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeSceneModel, bool>(
      builder: (_, showFish, child) => showFish
          ? Container(
              width: 235.tws_2,
              height: 128.tws_2,
              child: FlareActor(
                'assets/animations/fish.flr',
                animation: '1',
                fit: BoxFit.fitWidth,
                shouldClip: false,
                antialias: false,
              ),
            )
          : SizedBox.shrink(),
      selector: (_, model) => model.scene.showFish,
    );
  }
}

class _TempContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 149.tws_2,
      height: 51.tws_2,
      color: Colors.red.withOpacity(0.5),
    );
  }
}
