import 'package:bestBrain/model/logic/jail_logic.dart';
import 'package:flutter/material.dart';

class JailModel with ChangeNotifier {
  BuildContext context;

  JailLogic logic;

  final String peopleSvgPath;

  final String tag;

  String tipText;

  JailModel(this.peopleSvgPath, this.tag) {
    logic = JailLogic(this);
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
