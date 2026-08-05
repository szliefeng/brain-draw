import 'package:bestBrain/model/logic/level_list_logic.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LevelListModel extends ChangeNotifier {
  BuildContext? context;

late   LevelListLogic logic;

late   RemoteConfigModel remoteConfigModel;

  int customPass = 0;

late   List<String> specialLevels;

late   ScrollController controller;

  bool isGoJump = false;

  GlobalKey globalKey = GlobalKey();

  LevelListModel(){
    logic = LevelListLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);

      logic.getSpecialLevel();
      await logic.getCustomPass();
      logic.jumpPosition();

      refresh();
    }
  }

  void setScrollController(ScrollController controller) {
    this.controller = controller;
  }

  void refresh() {
    notifyListeners();
  }
}
