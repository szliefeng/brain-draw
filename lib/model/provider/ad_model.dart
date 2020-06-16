import 'package:bestBrain/model/logic/ad_logic.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/model/bean/ad_detail_local.dart';

class AdModel with ChangeNotifier {
  BuildContext context;

  AdLogic logic;

  bool _isInit = false;

  AdDetailLocal homeAdDetail;

  AdModel() {
    logic = AdLogic(this);
  }

  void init() {
    if (_isInit) return;
    _isInit = true;

    logic.init();
  }

  void refresh() {
    notifyListeners();
  }
}
