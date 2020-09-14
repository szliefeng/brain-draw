import 'package:bestBrain/model/logic/detective_anim_logic.dart';
import 'package:flutter/material.dart';

class DetectiveAnimModel with ChangeNotifier {
  BuildContext context;

  DetectiveAnimLogic logic;

  GlobalKey paintBoardKey = GlobalKey();
  GlobalKey peopleKey = GlobalKey();

  AnimationController moveDownController;
  AnimationController moveOutController;
  AnimationController moveInController;

  Animation<Offset> offsetAnim;
  Animation scaleAnim;
  Animation<Offset> offsetPeopleAnim;
  Animation scalePeopleAnim;
  Animation opacityHandAnim;

  DetectiveAnimModel() {
    logic = DetectiveAnimLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
    }
  }

  void setAnimController(AnimationController moveDownController, AnimationController moveOutController, AnimationController moveInController) {
    this.moveDownController = moveDownController;
    this.moveOutController = moveOutController;
    this.moveInController = moveInController;
  }

  void refresh() {
    notifyListeners();
  }
}
