import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/logic/pet_edit_logic.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_model.dart';

class PetEditModel with ChangeNotifier {
  BuildContext context;

  PetEditLogic logic;

  PetModel petModel;

  HomeModel homeModel;

  PetDecorationStyle petDecorationStyle;

  int tabIndex = 0;

  PetEditModel() {
    logic = PetEditLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.petModel = Provider.of<PetModel>(context, listen: false);
      this.homeModel = Provider.of<HomeModel>(context, listen: false);

      logic.getPetDecorationStyle();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
