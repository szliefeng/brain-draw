import 'package:bestBrain/model/logic/internal_ad_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

class InternalAdModel with ChangeNotifier {
  BuildContext context;

  InternalAdLogic logic;

  final AdDetailLocal adDetailLocal;

  final int seconds;

  int time;

  bool showClose = false;

  InternalAdModel(this.adDetailLocal, this.seconds){
    this.logic = InternalAdLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      logic.showUmengEvent();
      logic.startCountdown();
    }
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic?.dispose();
    super.dispose();
  }
}
