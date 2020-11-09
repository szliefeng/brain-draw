import 'package:bestBrain/dialog/light_convert_coin_dialog.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

class PlayerLogic {
  PlayerModel _model;

  PlayerLogic(this._model);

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

  void checkOldLight(BuildContext context) async {
    var sp = await SpUtil.instance;
    var oldLight = sp.getInt(SharedPreferencesKeys.tipCount) ?? 0;

    if (oldLight > 0) {
      int convertCoin = (oldLight * 105).toInt();
      var result = await showLightConvertCoinDialog(context, oldLight, convertCoin);
      if (result == true) {
        var sp = await SpUtil.instance;
        sp.remove(SharedPreferencesKeys.tipCount);
        if (result) addCoin(convertCoin);
      }
    }
  }
}
