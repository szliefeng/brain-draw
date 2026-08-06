import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/logic/detective_logic.dart';
import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'detective_anim_model.dart';

enum CompleteStatus{
  NONE,
  SUCCESS,
  FAILURE,
}

class DetectiveModel with ChangeNotifier {
  BuildContext? context;

late   DetectiveLogic logic;

late   PeopleChooseModel peopleChooseModel;

late   DetectiveAnimModel detectiveAnimModel;

late   DetectivePaintBoardModel detectivePaintBoardModel;

late   GameDetectiveBean gameDetectiveBean;

  int index = 0;

late   String? tipText;

  CompleteStatus completeStatus = CompleteStatus.NONE;

  //从0开始
  int? level;

  DetectiveModel({this.level}) {
    logic = DetectiveLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      peopleChooseModel = Provider.of<PeopleChooseModel>(context, listen: false);
      detectiveAnimModel = Provider.of<DetectiveAnimModel>(context, listen: false);
      detectivePaintBoardModel = Provider.of<DetectivePaintBoardModel>(context, listen: false);

      logic.getGameDetectiveBean();
      logic.startEvent();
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
