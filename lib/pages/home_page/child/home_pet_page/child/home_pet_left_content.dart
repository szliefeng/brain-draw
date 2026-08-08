import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade_tip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';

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
                Selector2<HomeSceneModel, PetModel, Tuple2<bool, bool?>>(
                  key: HomeSceneModel.upgradeKey,
                  builder: (_, tuple, child) =>
                      tuple.item2 != true ? SceneLock() : tuple.item1 ? SceneMax() : SceneUpgrade(),
                  selector: (_, sceneModel, petModel) => Tuple2(sceneModel.isMax, petModel.isComplete),
                ),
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
              child: Selector<HomePetModel, Tuple2<bool, int>>(
                builder: (_, tuple, child) => tuple.item1 ? GameHintChangeWidget(
                  "-${tuple.item2}",
                  width: 79.w,
                  control: CustomAnimationControl.playFromStart,
                  speed: 0.5,
                ) : SizedBox(),
                selector: (_, model) => Tuple2(model.isUpgrade, model.upgradeCoin),
              ),
            ),
          ),
        ),
        SceneUpgradeTip(),
      ],
    );
  }
}
