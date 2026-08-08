import 'package:bestBrain/model/bean/lock_mode_bean.dart';
import 'package:bestBrain/model/logic/lock_mode_logic.dart';
import 'package:flutter/material.dart';

const String LOCK_DETECTIVE = 'lock_detective';

class LockModeModel with ChangeNotifier {
  BuildContext? context;

late   LockModeLogic logic;

  late Map<String, LockModeBean> lockModeMap = {};

  LockModeModel() {
    logic = LockModeLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      logic.initLockModeMap();
      await logic.getLockStatusMap();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
