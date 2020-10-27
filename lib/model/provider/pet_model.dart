import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/logic/pet_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

//10级才是完全体
const int petCompleteLevel = 20;
const int petLevelSplit1 = 5;
const int petLevelSplit2 = 10;
const int petLevelSplit3 = 15;

class PetModel with ChangeNotifier {
  BuildContext context;

  PetLogic logic;

  PlayerModel playerModel;

  GlobalModel globalModel;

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
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);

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

  @override
  void dispose() {
    logic?.dispose();
    super.dispose();
  }
}
