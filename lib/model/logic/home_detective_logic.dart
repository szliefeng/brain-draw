import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/music_play_util.dart';

class HomeDetectiveLogic {
  HomeDetectiveModel _model;

  Timer _timer;

  HomeDetectiveLogic(this._model);

  Future getData() async {
    var sp = await SpUtil.instance;
    _model.customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;
    if (_model.customsPass >= gameDetectiveList.length) {
      //通关
      _completeAll();
      return;
    }

    _model.gameDetectiveBean = gameDetectiveList[_model.customsPass];
  }

  void _completeAll() {}

  //判断是否改变
  void checkChange() async {
    if (_model.customsPass == null) return;

    var sp = await SpUtil.instance;
    var customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;

    if (_model.customsPass != customsPass) {
      //发生了改变

      //显示头像 显示APPROVED 隐藏GO按钮 禁止点击
      _model.passCustomsPass = _model.customsPass;
      _model.refresh();

      //切换下一个card
      _timer?.cancel();
      _timer = Timer(const Duration(milliseconds: 500), () {
        _model.customsPass = customsPass;
        _model.gameDetectiveBean = gameDetectiveList[customsPass];
        _model.refresh();
      });

      //显示GO按钮 允许点击

      // _change(customsPass);
      // _model.customsPass = customsPass;
    }
  }

  void _change(int customsPass) {
    if (_model.customsPass >= gameDetectiveList.length) {
      //通关
      _completeAll();
      return;
    }

    _model.gameDetectiveBean = gameDetectiveList[customsPass];
  }

  void startDetective() {
    if (_model.customsPass == null) return;

    MusicPlayUtil.playButtonMusic(_model.context);
    PageConfig.instance.startDetectivePage(_model.context, level: _model.customsPass);
  }

  void dispose(){
    _timer?.cancel();
    _timer = null;
  }
}
