import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

import 'child/home_bottom_pet_edit.dart';
import 'child/home_scene_bg.dart';
import 'child/home_pet_content.dart';
import 'child/home_pet_left_content.dart';
import 'child/home_pet_top.dart';
import 'child/home_push_ad.dart';
import 'child/home_scene_fore.dart';
import 'child/pet_edit_home.dart';

class HomePetPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<HomePetModel>(context, listen: false).setContext(context);

    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Positioned.fill(
          child: HomeSceneBg(),
        ),
        Positioned(
          top: 125.w,
          right: 0,
          child: HomePushAd(),
        ),
        Align(
          alignment: Alignment(0, 0.35),
          child: HomePetContent(),
        ),
        Positioned.fill(
          child: IgnorePointer(
            child: HomeSceneFore(),
          ),
        ),
        SceneUpgradeCongratulation(),
        Align(
          alignment: Alignment(-1, -0.2),
          child: HomePetLeftContent(),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: HomePetTop(),
        ),
        Align(
          alignment: Alignment.topLeft,
          child: PetEditHome(),
        ),
        Align(
          alignment: Alignment.bottomCenter,
          child: HomeBottomPetEdit(),
        ),
      ],
    );
  }
}
