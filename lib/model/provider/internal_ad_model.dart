import 'package:bestBrain/model/logic/internal_ad_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

class InternalAdModel with ChangeNotifier {
  BuildContext context;

  InternalAdLogic logic;

  final AdDetailLocal adDetailLocal;

  InternalAdModel(this.adDetailLocal){
    this.logic = InternalAdLogic(this);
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
