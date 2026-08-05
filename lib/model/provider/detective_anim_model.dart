import 'package:bestBrain/model/logic/detective_anim_logic.dart';
import 'package:flutter/material.dart';

class DetectiveAnimModel with ChangeNotifier {
  BuildContext? context;

late   DetectiveAnimLogic logic;

  GlobalKey paintBoardKey = GlobalKey();

late   AnimationController moveDownController;
late   AnimationController moveOutController;
late   AnimationController moveInController;

late   Animation<Offset> offsetAnim;
late   Animation scaleAnim;
late   Animation<Offset> offsetPeopleAnim;
late   Animation opacityHandAnim;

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
