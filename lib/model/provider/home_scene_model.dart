import 'package:bestBrain/model/bean/scene.dart';
import 'package:bestBrain/model/logic/home_scene_logic.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeSceneModel with ChangeNotifier {
  BuildContext? context;

late   HomeSceneLogic logic;

late   PlayerModel playerModel;

  //当前用的场景
  Scene scene = Scene.def();

late   Scene upgradeScene;

  bool isMax = false;

  // 提示新获得的鸭子  1~5
  int petRewardedTipIndex = 0;

  static final GlobalKey upgradeKey = GlobalKey();

  HomeSceneModel() {
    logic = HomeSceneLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.playerModel = Provider.of<PlayerModel>(context, listen: false);

      logic.getList();
      await logic.getLevel();
      logic.getScene();
      logic.getUpgradeScene();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
