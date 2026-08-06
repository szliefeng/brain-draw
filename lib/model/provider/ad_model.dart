import 'package:bestBrain/model/logic/ad_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/model/bean/ad_detail_local.dart';

class AdModel with ChangeNotifier {
  BuildContext? context;

late   AdLogic logic;

late   AdDetailLocal? homeAdDetail;

  AdModel() {
    logic = AdLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      logic.init();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
