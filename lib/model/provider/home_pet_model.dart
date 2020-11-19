import 'package:bestBrain/model/logic/home_pet_logic.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePetModel with ChangeNotifier {
  BuildContext context;

  HomePetLogic logic;

  HomeModel homeModel;

  HomeSceneModel homeSceneModel;

  bool showUpgradeNoCoinTip = false;

  AnimationController upgradeNoCoinTipController;

  ///是否升级完的标志
  bool isUpgrade = false;

  HomePetModel() {
    logic = HomePetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.homeModel = Provider.of<HomeModel>(context, listen: false);
      this.homeSceneModel = Provider.of<HomeSceneModel>(context, listen: false);
    }
  }

  void setUpgradeNoCoinTipController(AnimationController controller) {
    this.upgradeNoCoinTipController = controller;
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}
