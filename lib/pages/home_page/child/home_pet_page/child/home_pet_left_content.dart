import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_change_anim.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_clothes_tip.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_edit.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade_tip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';

import 'scene_lock.dart';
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
                Selector2<HomeSceneModel, PetModel, Tuple2<bool, bool>>(
                  builder: (_, tuple, child) =>
                      tuple.item2 != true ? SceneLock() : tuple.item1 ? SceneMax() : SceneUpgrade(),
                  selector: (_, sceneModel, petModel) => Tuple2(sceneModel.isMax, petModel.isComplete),
                ),
                Selector<PetModel, bool>(
                  builder: (_, isLock, child) => isLock != true ? PetLockEdit() : PetEdit(),
                  selector: (_, model) => model.isComplete,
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
              child: Selector<HomePetModel, bool>(
                builder: (_, isUpgrade, child) => GameHintChangeWidget(
                  "-${Provider.of<HomePetModel>(context, listen: false).homeSceneModel.scene.coin}",
                  width: 79.w,
                  control: isUpgrade ? CustomAnimationControl.PLAY_FROM_START : CustomAnimationControl.STOP,
                  speed: 0.5,
                ),
                selector: (_, model) => model.isUpgrade,
              ),
            ),
          ),
        ),
        SceneUpgradeTip(),
        PetClothesTip(),
      ],
    );
  }
}
