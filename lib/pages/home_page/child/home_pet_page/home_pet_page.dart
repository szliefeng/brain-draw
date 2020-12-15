import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/scene_upgrade.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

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
          alignment: Alignment.centerRight,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Selector<PetModel, Tuple3>(
                builder: (_, tuple, child) => Text('宠物装饰\n当前等级：${tuple.item1}\n是否满级：${tuple.item2}\n下一级需要金币：${tuple.item3?.coin}') ,
                selector: (_, model) => Tuple3(model.decorationLevel, model.isMax, model.nextUpgradeDecoration),
              ),
              RaisedButton(
                onPressed: () => Provider.of<PetModel>(context, listen: false).logic.onUpgradeDecoration(),
                child: Text('升级宠物装饰'),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
