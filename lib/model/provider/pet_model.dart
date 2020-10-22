import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/logic/pet_logic.dart';
import 'package:flutter/material.dart';

//10级才是完全体
const int petCompleteLevel = 10;

class PetModel with ChangeNotifier {
  BuildContext context;

  PetLogic logic;

  List<PetDecorationStyle> list;

  Map<String, List<int>> unlockIdMap;

  Map<String, PetDecoration> selectDecorationMap;

  //完全体
  bool isComplete;

  int level = 0;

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
      await logic.getLevel();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
