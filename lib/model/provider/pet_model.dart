import 'package:bestBrain/model/bean/pet_decoration.dart';
import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/logic/pet_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const int petCompleteLevel = 7;
const int petLevelSplit = 3;

class PetModel with ChangeNotifier {
  BuildContext? context;

late   PetLogic logic;

late   PlayerModel playerModel;

late   GlobalModel globalModel;

  //完全体
  bool? isComplete;

  int level = 0;

  ///说话的
  int speakSentence = 0;

  List<String> speaks = [];

  List<RichTextData> speak = [];

  int decorationLevel = 0;

  PetDecoration decoration = PetDecoration.def();

  bool isDecorationMax = false;

  // 衣服升级特效
  bool isShowClothesUpgradeEffect = false;
late   int upgradeClothesLevel;

  // 装扮等级 关卡等级的映射关系
  late Map<int, int> decorationLevelMap = {};

  bool isShowPetLeaving = false;

  PetModel() {
    logic = PetLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);

      logic.getPetDecorationList();
      logic.getDecorationLevelMap();
      logic.initSpeaks();

      await logic.getLevel();
      await logic.getDecorationLevel();
      logic.getDecoration();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}
