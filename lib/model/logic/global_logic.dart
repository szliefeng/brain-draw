import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/tip_count_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GlobalLogic {
  GlobalModel _model;

  GlobalLogic(this._model);

  Future getLanguage() async {
    SpUtil sp = await SpUtil.instance;
    List list = sp.getStringList(SharedPreferencesKeys.currentLanguageCode);

    if (list == null || list.length == 0) {
      _model.currentLocale = null;
    } else {
      _model.currentLocale = Locale(list[0], list[1]);
    }
  }

  Future changeLanguage(Locale local) async {
    if (_model.currentLocale == local) return;

    if (local == null) return;

    SpUtil sp = await SpUtil.instance;

    _model.currentLocale = local;

    sp.putStringList(SharedPreferencesKeys.currentLanguageCode, [local.languageCode, local.countryCode ?? ""]);

    _model.refresh();
  }

  Future getIsPlayMusic() async {
    var sp = await SpUtil.instance;
    _model.isPlayMusic = sp.getBool(SharedPreferencesKeys.isPlayMusic) ?? true;
  }

  Future changePlayMusic(bool b) async {
    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isPlayMusic, b);
  }

  Future getIsVibration() async {
    var sp = await SpUtil.instance;
    _model.isVibration = sp.getBool(SharedPreferencesKeys.isVibration) ?? false;
  }

  Future changeVibration(bool b) async {
    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isVibration, b);
  }

  Future getIsShowCartoon() async {
    var sp = await SpUtil.instance;
    var cartoon = sp.getBool(SharedPreferencesKeys.isShowCartoon);
    if (cartoon == null) {
      int config = Provider.of<RemoteConfigModel>(_model.context, listen: false).showCartoon2;
      if (config == 2) {
        _model.isShowCartoon = true;
      } else if (config == 3) {
        debugPrint("set show == false");
        _model.isShowCartoon = false;
      }
    } else {
      _model.isShowCartoon = cartoon ?? true;
    }
  }

  Future changeShowCartoon(bool b) async {
    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isShowCartoon, b);
  }

  initTipCount() async {
    _model.tipCount = await TipCountHelper.getTipCount();
  }

  Future<bool> reduceTipCount(int count) async {
    if (_model.tipCount - count < 0) {
      return false;
    }
    var bool = await TipCountHelper.reduceTipCount(count);
    if (bool) {
      _model.tipCount -= count;
    }
    _model.refresh();

    return bool;
  }

  increaseTipCount(int count, {bool isUpdate = true}) async {
    TipCountHelper.addTipCount(count);
    _model.tipCount += count;
    _model.refresh();
  }
}
