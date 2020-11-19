import 'package:bestBrain/model/bean/scene.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_edit.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade_tip_no_coin.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/home_pet_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';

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
            padding: EdgeInsets.only(left: 14.w),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Selector<HomeSceneModel, bool>(
                  builder: (_, isMax, child) => isMax ? SceneMax() : SceneUpgrade(),
                  selector: (_, model) => model.isMax,
                ),
                SizedBox(height: 8.w),
                PetEdit(),
              ],
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(0.w, -40.w),
          child: Container(
            height: 50.w,
            child: HomePetSlideAnim(
              tween: Tween<Offset>(begin: Offset.zero, end: Offset(-1, 0)),
              child: Selector<HomePetModel, bool>(
                builder: (_, isUpgrade, child) => GameHintChangeWidget(
                  "-${Provider.of<HomePetModel>(context, listen: false).homeSceneModel.scene.coin}",
                  control: isUpgrade ? CustomAnimationControl.PLAY_FROM_START : CustomAnimationControl.STOP,
                  speed: 0.5,
                ),
                selector: (_, model) => model.isUpgrade,
              ),
            ),
          ),
        ),
        Transform.translate(
          offset: Offset(37.5.w, -41.5.w),
          child: SceneUpgradeTipNoCoin(),
        ),
      ],
    );
  }
}
