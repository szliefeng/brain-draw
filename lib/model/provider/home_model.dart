import 'package:bestBrain/model/logic/home_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeModel extends ChangeNotifier {
  BuildContext context;

  HomeLogic logic;

  GlobalModel globalModel;

  bool isPetEditPage = false;

  bool isShowPetContinue = false;

  AnimationController petEditController;

  AnimationController eggController;

  int page = 0;

  HomeModel() {
    logic = HomeLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);
      logic.initEventBus();
    }
  }

  void setPetEditController(AnimationController animationController) {
    this.petEditController = animationController;
  }

  void setEggController(AnimationController animationController) {
    this.eggController = animationController;
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic?.dispose();
    super.dispose();
  }
}
