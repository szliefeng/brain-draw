import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/cupertino.dart';

class JailLogic {
  JailModel _model;

  JailLogic(this._model);

  void onHome() {
    MusicPlayUtil.playButtonMusic(_model.context);

    showGameSettingDialog(_model.context, exitGameCall: () {});
  }

  void onNextCase() {
    MusicPlayUtil.playButtonMusic(_model.context);

    Navigator.pop(_model.context);
  }
}
