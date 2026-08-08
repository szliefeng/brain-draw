import 'dart:async';

import 'package:bestBrain/model/logic/home_pet_logic.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

enum PetUpgradeTip {
  noCoin,
  fullLevel,
  noComplete,
  guide,
}

class HomePetModel with ChangeNotifier {
  BuildContext? context;

late   HomePetLogic logic;

late   HomeModel homeModel;

late   HomeSceneModel homeSceneModel;

late   PetModel petModel;

  bool showUpgradeTip = false;

  PetUpgradeTip petSceneUpgradeTip = PetUpgradeTip.noCoin;
  
  late   AnimationController upgradeTipController;

late   AnimationController speakController;

  bool showSpeak = false;

  ///是否升级完的标志
  bool isUpgrade = false;

  int upgradeCoin = 0;

  bool showAllLockPetChallengeTip = false;

  HomePetModel() {
    logic = HomePetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.homeModel = Provider.of<HomeModel>(context, listen: false);
      this.homeSceneModel = Provider.of<HomeSceneModel>(context, listen: false);
      this.petModel = Provider.of<PetModel>(context, listen: false);
    }
  }

  void setUpgradeTipController(AnimationController controller) {
    this.upgradeTipController = controller;
  }

  void setSpeakController(AnimationController controller){
    this.speakController = controller;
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
