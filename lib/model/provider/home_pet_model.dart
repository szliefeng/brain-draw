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
  BuildContext context;

  HomePetLogic logic;

  HomeModel homeModel;

  HomeSceneModel homeSceneModel;

  PetModel petModel;

  bool showUpgradeTip = false;

  PetUpgradeTip petSceneUpgradeTip;
  
  PetUpgradeTip petDecorationTip;

  AnimationController upgradeTipController;

  AnimationController clothesTipController;

  bool showClothesTip = false;

  AnimationController speakController;

  bool showSpeak = false;

  ///是否升级完的标志
  bool isUpgrade = false;

  int upgradeCoin;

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

  void setClothesTipController(AnimationController controller) {
    this.clothesTipController = controller;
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
