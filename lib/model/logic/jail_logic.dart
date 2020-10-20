import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';

class JailLogic {
  JailModel _model;

  JailLogic(this._model);

  void onHome() {
    FeedbackUtil.click();

    showGameSettingDialog(_model.context);
  }

  void onNextCase() {
    FeedbackUtil.click();

    Navigator.pop(_model.context);
  }
}
