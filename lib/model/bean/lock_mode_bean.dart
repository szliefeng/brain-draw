import 'package:flutter/material.dart';

class LockModeBean {
  String key;
  int level;
  bool status;

  LockModeBean({@required this.key, @required this.level, this.status = false});
}
