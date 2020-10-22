import 'package:bestBrain/model/logic/main_line_list_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class MainLineListModel with ChangeNotifier {
  BuildContext context;

  MainLineListLogic logic;

  GlobalModel globalModel;

  final int initPage;

  bool isShrinkageTopBar = false;

  MainLineListModel(this.initPage) {
    logic = MainLineListLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);
    }
  }

  void refresh() {
    notifyListeners();
  }
}
