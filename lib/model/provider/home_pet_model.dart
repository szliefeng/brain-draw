import 'package:bestBrain/model/logic/home_pet_logic.dart';
import 'package:flutter/material.dart';

class HomePetModel with ChangeNotifier {
  BuildContext context;

  HomePetLogic logic;

  HomePetModel() {
    logic = HomePetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
    }
  }

  void refresh() {
    notifyListeners();
  }
}
