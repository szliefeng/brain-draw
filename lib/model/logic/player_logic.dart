import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

class PlayerLogic {
  PlayerModel _model;

  PlayerLogic(this._model);

  Future getLight() async {
    var sp = await SpUtil.instance;
    var light = sp.getInt(SharedPreferencesKeys.tipCount) ?? 0;
    // _model.light = sp.getInt(SharedPreferencesKeys.tipCount) ?? 0;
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

  Future _saveCoin() async {
    var sp = await SpUtil.instance;
    return sp.putInt(SharedPreferencesKeys.coin, _model.coin);
  }
}
