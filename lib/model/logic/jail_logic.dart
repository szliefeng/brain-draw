import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:flutter/cupertino.dart';

class JailLogic {
  JailModel _model;

  JailLogic(this._model);

  void onHome() {
    showGameSettingDialog(_model.context, exitGameCall: () {});
  }

  void onNextCase() {
    Navigator.pop(_model.context);
  }
}
