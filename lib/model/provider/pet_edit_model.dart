import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/logic/pet_edit_logic.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetEditModel with ChangeNotifier {
  BuildContext context;

  PetEditLogic logic;

  PetModel petModel;

  PetDecorationStyle petDecorationStyle;

  int tabIndex = 0;

  bool isEdit = false;

  PetEditModel() {
    logic = PetEditLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.petModel = Provider.of<PetModel>(context, listen: false);

      logic.getPetDecorationStyle();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
