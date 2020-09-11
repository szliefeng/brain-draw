import 'package:bestBrain/model/logic/people_choose_logic.dart';
import 'package:flutter/material.dart';

class PeopleChooseModel with ChangeNotifier {
  BuildContext context;

  PeopleChooseLogic logic;

  //后面换成people的bean数据
  List<String> peopleList;

  //正确答案
  int answerIndex;

  int chooseIndex;

  Map<int, AnimationController> itemAnimControllerMap = {};

  ScrollController scrollController = ScrollController();

  PeopleChooseModel() {
    logic = PeopleChooseLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      logic.initScrollList();
    }
  }

  void updateItemAnimControllerMap(int index, AnimationController controller) {
    if (itemAnimControllerMap.containsKey(index)) {
      itemAnimControllerMap[index] = controller;
    } else {
      itemAnimControllerMap.putIfAbsent(index, () => controller);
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
