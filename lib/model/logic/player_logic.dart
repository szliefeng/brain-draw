import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';

class PlayerLogic {
  PlayerModel _model;

  PlayerLogic(this._model);

  Future getLight() async {
    var sp = await SpUtil.instance;
    _model.light = sp.getInt(SharedPreferencesKeys.tipCount) ?? 0;
  }

  Future getCoin() async {
    var sp = await SpUtil.instance;
    _model.coin = sp.getInt(SharedPreferencesKeys.coin) ?? 0;
  }

  void addCoin(int coin, {String method = ''}) async {
    BuriedPointUtils.instance.gtGetCoins(method, coin, _model.coin);

    _model.coin += coin;
    _model.refresh();

    _saveCoin();
  }

  bool useCoin(int coin, {String method = ''}) {
    if (_model.coin < coin) return false;

    BuriedPointUtils.instance.gtCostCoins(method, coin, _model.coin);

    _model.coin -= coin;
    _model.refresh();

    _saveCoin();
    return true;
  }

  void addLight(int light, {String? method}) {
    if (method != null) {
      BuriedPointUtils.instance.gtGetItem(method, light, _model.light);
    }

    _model.light += light;
    _model.refresh();

    _saveLight();
  }

  bool useLight(int light, {String method = ''}) {
    if (_model.light < light) return false;
    BuriedPointUtils.instance.gtCostItem(method, light, _model.light);

    _model.light -= light;
    _model.refresh();

    _saveLight();
    return true;
  }

  void add({int light = 0, int coin = 0, String method = ''}) {
    if (light <= 0 && coin <= 0) return;

    if (light > 0) {
      BuriedPointUtils.instance.gtGetItem(method, light, _model.light);

      _model.light += light;
      _saveLight();
    }

    if (coin > 0) {
      BuriedPointUtils.instance.gtGetCoins(method, coin, _model.coin);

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
