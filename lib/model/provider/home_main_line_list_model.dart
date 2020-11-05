import 'package:bestBrain/model/logic/main_line_list_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeMainLineListModel with ChangeNotifier {
  BuildContext context;

  HomeMainLineListLogic logic;

  GlobalModel globalModel;

  bool isShrinkageTopBar = false;

  PageController pageController;

  HomeMainLineListModel() {
    logic = HomeMainLineListLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);
    }
  }

  void setPageController(PageController controller){
    this.pageController = controller;
  }

  void refresh() {
    notifyListeners();
  }
}
