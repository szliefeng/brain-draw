import 'package:bestBrain/model/logic/home_ball_logic.dart';
import 'package:flutter/material.dart';

class HomeBallModel extends ChangeNotifier {
  BuildContext context;

  HomeBallLogic logic;

  PageController pageController;

  int level = 0;

  HomeBallModel() {
    logic = HomeBallLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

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
