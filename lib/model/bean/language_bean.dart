import 'dart:collection';

import 'package:flutter/cupertino.dart';

class LanguageBean {
  final Locale locale;

  final String languageName;

  bool _isSelect = false;

  bool get isSelect => _isSelect;

  set isSelect(bool b) {
    this._isSelect = b;
  }

  LanguageBean({this.languageName, this.locale, bool isSelect = false}) {
    this._isSelect = isSelect;
  }
}
