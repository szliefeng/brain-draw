import 'package:bestBrain/model/logic/home_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/show_interstitial_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeModel extends ChangeNotifier {
  BuildContext context;

  HomeLogic logic;

  ShowInterstitialModel showInterstitialModel;

  GlobalModel globalModel;

  bool isPetEditPage = false;

  AnimationController petEditController;

  HomeModel() {
    logic = HomeLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.showInterstitialModel = Provider.of<ShowInterstitialModel>(context, listen: false);
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);
    }
  }

  void setPetEditController(AnimationController animationController){
    this.petEditController = animationController;
  }

  void refresh() {
    notifyListeners();
  }
}
