import 'package:bestBrain/model/logic/detective_logic.dart';
import 'package:flutter/material.dart';

class DetectiveModel with ChangeNotifier {
  BuildContext context;

  DetectiveLogic logic;

  DetectiveModel() {
    logic = DetectiveLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
    }
  }

  void refresh() {
    notifyListeners();
  }
}
