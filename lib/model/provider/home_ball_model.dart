import 'package:bestBrain/model/logic/home_ball_logic.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBallModel extends ChangeNotifier {
  BuildContext context;

  HomeBallLogic logic;

  GlobalModel globalModel;

  PageController pageController;

  int level = 0;

  HomeBallModel() {
    logic = HomeBallLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);

      await logic.getLevel();
      logic.jumpPage();

      refresh();
    }
  }

  void setPageController(PageController controller){
    this.pageController = controller;
  }

  void refresh() {
    notifyListeners();
  }
}
