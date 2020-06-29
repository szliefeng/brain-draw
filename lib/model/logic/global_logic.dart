import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class GlobalLogic {
  GlobalModel _model;

  GlobalLogic(this._model);

  Future getLanguage() async {
    SpUtil sp = await SpUtil.instance;
    List list = sp.getStringList(SharedPreferencesKeys.currentLanguageCode);

    if (list == null || list.length == 0) {
      //跟随系统
      _model.currentLocale = null;
    } else {
      _model.currentLocale = Locale(list[0], list[1]);
    }
  }

  Future changeLanguage(Locale local) async {
    if (_model.currentLocale == local) return;

    SpUtil sp = await SpUtil.instance;

    if (local == null) {
      //跟随系统
      _model.currentLocale = null;
      sp.putStringList(SharedPreferencesKeys.currentLanguageCode, null);
    } else {
      _model.currentLocale = local;

      sp.putStringList(SharedPreferencesKeys.currentLanguageCode, [local.languageCode, local.countryCode]);
    }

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
    _model.isVibration = sp.getBool(SharedPreferencesKeys.isVibration) ?? true;
  }

  Future changeVibration(bool b) async {
    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isVibration, b);
  }
}
