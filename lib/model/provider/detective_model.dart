import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/model/logic/detective_logic.dart';
import 'package:bestBrain/model/provider/people_choose_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

class DetectiveModel with ChangeNotifier {
  BuildContext context;

  DetectiveLogic logic;

  PeopleChooseModel peopleChooseModel;

  List<String> clueList;

  int index = 0;

  String tipText;

  GlobalKey paintBoardKey = GlobalKey();
  GlobalKey peopleKey = GlobalKey();
  AnimationController moveDownController;
  AnimationController moveOutController;
  Animation<Offset> offsetAnim;
  Animation scaleAnim;
  Animation<Offset> offsetPeopleAnim;
  Animation scalePeopleAnim;
  Animation opacityHandAnim;

  DetectiveModel() {
    logic = DetectiveLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      peopleChooseModel = Provider.of<PeopleChooseModel>(context, listen: false);

      await logic.getClueData();

      refresh();
    }
  }

  void setAnimController(AnimationController moveDownController, AnimationController moveOutController) {
    this.moveDownController = moveDownController;
    this.moveOutController = moveOutController;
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
