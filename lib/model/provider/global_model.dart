import 'package:bestBrain/model/logic/global_logic.dart';
import 'package:flutter/material.dart';

class GlobalModel with ChangeNotifier {
  BuildContext context;

  GlobalLogic logic;

  Locale currentLocale;

  bool _isGaussianBlur = false;

  bool get isGaussianBlur => _isGaussianBlur;

  set isGaussianBlur(bool t) {
    this._isGaussianBlur = t;
    notifyListeners();
  }

  bool _isPlayMusic = true;

  bool get isPlayMusic => _isPlayMusic;

  set isPlayMusic(bool b) {
    this._isPlayMusic = b;
    logic.changePlayMusic(b);
    notifyListeners();
  }

  GlobalModel() {
    logic = GlobalLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      await logic.getLanguage();
      await logic.getIsPlayMusic();
      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
