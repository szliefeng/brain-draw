import 'package:bestBrain/model/bean/pet_decoration.dart';
import 'package:bestBrain/model/logic/pet_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const int petCompleteLevel = 6;
const int petLevelSplit = 3;

class PetModel with ChangeNotifier {
  BuildContext context;

  PetLogic logic;

  PlayerModel playerModel;

  GlobalModel globalModel;

  PetDecoration decoration = PetDecoration.def();

  int decorationLevel = 0;

  //完全体
  bool isComplete;

  int level = 0;

  ///说话的
  int speakSentence = 0;

  List<String> speaks;

  String get speak => speaks[speakSentence % speaks.length];

  PetDecoration nextUpgradeDecoration;

  bool isDecorationMax = false;

  PetModel() {
    logic = PetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);

      logic.getPetDecorationList();
      logic.initSpeaks();

      await logic.getLevel();
      await logic.getDecorationLevel();
      logic.getDecoration();
      logic.getNextUpgradeDecoration();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
