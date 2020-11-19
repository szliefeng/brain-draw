import 'package:bestBrain/model/logic/home_pet_logic.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePetModel with ChangeNotifier {
  BuildContext context;

  HomePetLogic logic;

  HomeModel homeModel;

  HomePetModel() {
    logic = HomePetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.homeModel = Provider.of<HomeModel>(context, listen: false);
    }
  }

  void refresh() {
    notifyListeners();
  }
}
