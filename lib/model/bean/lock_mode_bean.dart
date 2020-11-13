import 'package:flutter/material.dart';

typedef ShowNotification = Function(VoidCallback callback);

class LockModeBean {
  String key;
  int level;
  bool status;
  ShowNotification showNotification;

  LockModeBean({@required this.key, @required this.level, this.status = false, this.showNotification});
}
