import 'package:bestBrain/model/logic/internal_ad_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';
import 'package:provider/provider.dart';

class InternalAdModel with ChangeNotifier {
  BuildContext? context;

late   InternalAdLogic logic;

late   AdMobModel adMobModel;

  final AdDetailLocal adDetailLocal;

  final int seconds;

late   int time;

  bool showClose = false;

  InternalAdModel(this.adDetailLocal, this.seconds){
    this.logic = InternalAdLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.adMobModel = Provider.of<AdMobModel>(context, listen: false);

      logic.init();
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
