import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_edit.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade_tip_no_coin.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

import 'scene_max.dart';
import 'scene_upgrade.dart';

class HomePetLeftContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      // mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        HomePetSlideAnim(
          tween: Tween<Offset>(begin: Offset.zero, end: Offset(-1, 0)),
          child: Padding(
            padding: EdgeInsets.only(left: 9.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Selector<HomeSceneModel, bool>(
                  builder: (_, isMax, child) => isMax ? SceneMax() : SceneUpgrade(),
                  selector: (_, model) => model.isMax,
                ),
                PetEdit(),
              ],
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(35.w, -37.w),
          child: SceneUpgradeTipNoCoin(),
        ),
      ],
    );
  }
}
