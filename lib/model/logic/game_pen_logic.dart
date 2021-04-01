import 'package:bestBrain/model/bean/brush_bean.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class GamePenLogic {
  GamePenModel _model;

  GamePenLogic(this._model);

  Future getBrush() async {
    var spUtil = await SpUtil.instance;
    var brushName = spUtil.getString(SharedPreferencesKeys.brushName) ?? "brush_1";
    _model.brushBean = brushList.firstWhere((element) => element.brushName == brushName, orElse: () => brushList[0]);
  }

  void updateOffset(Offset offset) {
    _model.offset = offset;
    _model.show = true;
    _model.refresh();
  }

  void hide() {
    _model.show = false;
    _model.refresh();
  }

  void eraseMode() {
    if (_model.eraseMode) return;

    debugPrint('eraseMode');

    _model.eraseMode = true;
    // _model.brushBean = BrushBean(brushName: "brush_erase", brushPic: R.assetsImagesBrushErase, width: (76 * 0.6).toInt(), height: (116 * 0.6).toInt());
    _model.brushBean = BrushBean(brushName: "brush_erase", brushPic: R.assetsImagesBrushErase, width: 60, height: 60);
    _model.refresh();
  }

  void brushMode() async {
    if (!_model.eraseMode) return;

    _model.eraseMode = false;
    await getBrush();
    _model.refresh();
  }
}
