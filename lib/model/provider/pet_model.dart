import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/logic/pet_logic.dart';
import 'package:flutter/material.dart';

class PetModel with ChangeNotifier {
  BuildContext context;

  PetLogic logic;

  List<PetDecorationStyle> list;

  Map<String, List<int>> unlockIdMap;

  Map<String, PetDecoration> selectDecorationMap;

  PetModel() {
    logic = PetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      logic.getPetDecorationStyleList();

      logic.initUnlockIdMap();
      logic.initSelectDecorationMap();

      await logic.getData();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
