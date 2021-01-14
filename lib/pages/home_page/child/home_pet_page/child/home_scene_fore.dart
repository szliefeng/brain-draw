import 'dart:ui';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/pet_rewarded_tip_anim.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter_screenutil/size_extension.dart';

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
                  child: _PetRewardedTip(
                    index: 1,
                    image: R.assetsImagesPetRewardedTip1,
                    textAlignmentY: 0.2,
                    animAlignment: Alignment(-0.2, -1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 8.tws_2,
                  top: 413.tws_2,
                  child: _PetRewardedTip(
                    index: 2,
                    image: R.assetsImagesPetRewardedTip2,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(-0.4, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 205.tws_2,
                  top: 294.tws_2,
                  child: _PetRewardedTip(
                    index: 3,
                    image: R.assetsImagesPetRewardedTip3,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(0.2, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 200.tws_2,
                  top: 395.tws_2,
                  child: _PetRewardedTip(
                    index: 4,
                    image: R.assetsImagesPetRewardedTip4,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(-0.1, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 18.tws_2,
                  top: 284.tws_2,
                  child: _PetRewardedTip(
                    index: 5,
                    image: R.assetsImagesPetRewardedTip5,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(-0.1, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 32.tws_2,
                  top: 157.tws_2,
                  child: _PetRewardedTip(
                    index: 6,
                    image: R.assetsImagesPetRewardedTip6,
                    textAlignmentY: 0.2,
                    animAlignment: Alignment(-0.1, -1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 51.tws_2,
                  top: 374.tws_2,
                  child: _PetRewardedTip(
                    index: 7,
                    image: R.assetsImagesPetRewardedTip7,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(-0.1, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 206.tws_2,
                  top: 172.tws_2,
                  child: _PetRewardedTip(
                    index: 8,
                    image: R.assetsImagesPetRewardedTip8,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(0.4, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 190.tws_2,
                  top: 438.tws_2,
                  child: _PetRewardedTip(
                    index: 9,
                    image: R.assetsImagesPetRewardedTip9,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(0.1, 1.0),
                  ),
                ),
                _ScenePositioned(
                  left: 133.tws_2,
                  top: 160.tws_2,
                  child: _PetRewardedTip(
                    index: 10,
                    image: R.assetsImagesPetRewardedTip10,
                    textAlignmentY: -0.2,
                    animAlignment: Alignment(-0.1, 1.0),
                  ),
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

class _PetRewardedTip extends StatelessWidget {
  final int index;
  final String image;
  final double textAlignmentY;
  final Alignment animAlignment;

  _PetRewardedTip({@required this.index, @required this.image, @required this.textAlignmentY, @required this.animAlignment});

  @override
  Widget build(BuildContext context) {
    return Selector<HomeSceneModel, int>(
      builder: (_, tipIndex, child) => tipIndex == index
          ? PetRewardedTipAnim(
              child: Container(
                width: 149.tws_2,
                height: 52.tws_2,
                decoration: BoxDecoration(
                  image: DecorationImage(image: AssetImage(image)),
                ),
                alignment: Alignment(0, textAlignmentY),
                child: Text(
                  S.of(context).thank_you_for_saving_me,
                  style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold),
                ),
              ),
              alignment: animAlignment,
              onDismiss: () => Provider.of<HomeSceneModel>(context, listen: false).logic.petRewardedTipComplete(),
            )
          : SizedBox.shrink(),
      selector: (_, model) => model.petRewardedTipIndex,
    );
  }
}
