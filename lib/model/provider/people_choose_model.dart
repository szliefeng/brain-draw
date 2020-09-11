import 'package:bestBrain/model/logic/people_choose_logic.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PeopleItemController {
  AnimationController controller;
  VoidCallback moveOut;

  PeopleItemController(this.controller, this.moveOut);
}

class PeopleChooseModel with ChangeNotifier {
  BuildContext context;

  PeopleChooseLogic logic;

  DetectiveModel detectiveModel;

  //后面换成people的bean数据
  List<String> peopleList;

  //正确答案
  int answerIndex;

  int chooseIndex;

  Map<int, PeopleItemController> itemControllerMap = {};

  ScrollController scrollController = ScrollController();
  bool isScrolled = true; //控制能否滑动

  bool showArrest = false;

  PeopleChooseModel() {
    logic = PeopleChooseLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      detectiveModel = Provider.of<DetectiveModel>(context, listen: false);

      logic.initScrollList();
    }
  }

  void updateItemControllerMap(Object key, PeopleItemController controller) {
    if (itemControllerMap.containsKey(key)) {
      itemControllerMap[key] = controller;
    } else {
      itemControllerMap.putIfAbsent(key, () => controller);
    }
  }

  void removeItemControllerMap(Object key) {
    if (itemControllerMap.containsKey(key)) itemControllerMap.remove(key);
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
