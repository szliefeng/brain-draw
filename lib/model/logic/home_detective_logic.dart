import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/music_play_util.dart';

class HomeDetectiveLogic {
  HomeDetectiveModel _model;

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

  void _completeAll() {
    _model.gameDetectiveBean = null;
  }

  //判断是否改变
  void checkChange() async {
    if (_model.customsPass == null) return;

    var sp = await SpUtil.instance;
    var customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;

    if (_model.customsPass != customsPass) {
      //发生了改变
      _change(customsPass);
      _model.customsPass = customsPass;
      _model.refresh();
    }
  }

  void _change(int customsPass) {
    if (_model.customsPass >= gameDetectiveList.length) {
      //通关
      _completeAll();
      return;
    }

    _model.gameDetectiveBean = gameDetectiveList[_model.customsPass];
  }

  void startDetective() {
    if (_model.customsPass == null) return;

    MusicPlayUtil.playButtonMusic(_model.context);
    PageConfig.instance.startDetectivePage(_model.context, level: _model.customsPass);
  }
}
