import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

class PlayerLogic {
  PlayerModel _model;

  PlayerLogic(this._model);

  Future getLight() async {
    var sp = await SpUtil.instance;
    _model.light = sp.getInt(SharedPreferencesKeys.tipCount) ?? 0;

    debugPrint('light: ${_model.light}');
  }

  Future getCoin() async {
    var sp = await SpUtil.instance;
    _model.coin = sp.getInt(SharedPreferencesKeys.coin) ?? 0;
  }

  void addCoin(int coin) async {
    _model.coin += coin;
    _model.refresh();

    _saveCoin();
  }

  bool useCoin(int coin) {
    if (_model.coin < coin) return false;

    _model.coin -= coin;
    _model.refresh();

    _saveCoin();
    return true;
  }

  void addLight(int light) {
    _model.light += light;
    _model.refresh();

    _saveLight();
  }

  bool useLight(int light) {
    if (_model.light < light) return false;

    _model.light -= light;
    _model.refresh();

    _saveLight();
    return true;
  }

  void add({int light = 0, int coin = 0}) {
    if (light <= 0 && coin <= 0) return;

    if (light > 0) {
      _model.light += light;
      _saveLight();
    }

    if (coin > 0) {
      _model.coin += coin;
      _saveCoin();
    }

    _model.refresh();
  }

  Future _saveCoin() async {
    var sp = await SpUtil.instance;
    return sp.putInt(SharedPreferencesKeys.coin, _model.coin);
  }

  Future _saveLight() async {
    var sp = await SpUtil.instance;
    return sp.putInt(SharedPreferencesKeys.tipCount, _model.light);
  }
}
