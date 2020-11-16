import 'package:bestBrain/model/bean/lock_mode_bean.dart';
import 'package:bestBrain/model/logic/lock_mode_logic.dart';
import 'package:flutter/material.dart';

const String LOCK_DETECTIVE = 'lock_detective';
const String LOCK_BALL = 'lock_ball';

class LockModeModel with ChangeNotifier {
  BuildContext context;

  LockModeLogic logic;

  Map<String, LockModeBean> lockModeMap;

  int _timer;

  int get timer => _timer;

  set timer(int value){
    this._timer = value;
    notifyListeners();
  }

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
