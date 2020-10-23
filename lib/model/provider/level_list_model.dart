import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/logic/level_list_logic.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LevelListModel extends ChangeNotifier {
  BuildContext context;

  LevelListLogic logic;

  RemoteConfigModel remoteConfigModel;

  int customPass = 0;

  List<String> specialLevels;

  ScrollController controller;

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
