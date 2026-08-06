import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GlobalLogic {
  GlobalModel _model;

  List<VoidCallback> _onChangeLanguageListeners = [];

  GlobalLogic(this._model);

  Future getFirstOpenTime() async {
    var sp = await SpUtil.instance;
    var firstOpenTime = sp.getInt(SharedPreferencesKeys.firstOpenTime) ?? -1;
    if (firstOpenTime == -1) {
      firstOpenTime = DateTime.now().millisecondsSinceEpoch;
      sp.putInt(SharedPreferencesKeys.firstOpenTime, firstOpenTime);
    }
    _model.firstOpenTime = firstOpenTime;
  }

  Future getLanguage() async {
    SpUtil sp = await SpUtil.instance;
    List<String>? list = sp.getStringList(SharedPreferencesKeys.currentLanguageCode);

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

    _onChangeLanguageListeners?.forEach((listener)=> listener?.call());

    _model.refresh();
  }

  Future getIsNotQuietCartoon() async {
    var sp = await SpUtil.instance;
    var cartoon = sp.getBool(SharedPreferencesKeys.isQuietCartoon);
    if (cartoon == null) {
      _model.isNotQuietCartoon = Provider.of<RemoteConfigModel>(_model.context!, listen: false).quietCartoon;
    } else {
      _model.isNotQuietCartoon = cartoon ?? true;
    }
  }

  Future changeQuietCartoon(bool b) async {
    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isQuietCartoon, b);
  }

  void onLight(BuildContext context) {
    FeedbackUtil.click();

    _model.isGameToStore = false;
    PageConfig.instance.startStorePage(context);
  }

  void onCoin(BuildContext context) {
    FeedbackUtil.click();

    _model.isGameToStore = false;
    PageConfig.instance.startStorePage(context);
  }

  void updatePetComplete(bool isComplete){
    _model.petComplete = isComplete;
    _model.refresh();
  }

  void addInterstitialLevelCount(int limit) async {
    var sp = await SpUtil.instance;
    var level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    if (level > limit) {
      _model.interstitialLevelCount ++;
    }
  }

  void addChangeLanguageListener(VoidCallback listener){
    if(!_onChangeLanguageListeners.contains(listener)) _onChangeLanguageListeners.add(listener);
  }

  void removeChangeLanguageListener(VoidCallback listener){
    if(_onChangeLanguageListeners.contains(listener)) _onChangeLanguageListeners.remove(listener);
  }

  /// 当前时间 距离 第一次打开的天数
  Future<int> getDay() async {
    if(_model.firstOpenTime == -1){
      await getFirstOpenTime();
      _model.refresh();
    }
    var first = DateTime.fromMillisecondsSinceEpoch(_model.firstOpenTime);
    // 按实际天数来
    var day = DateTime.now().difference(first).inDays + 1;
    debugPrint('day: $day');
    return day;
  }

  /// 日期-天数  用来埋点的tag
  Future<String> getDateAndDayTag() async {
    await getFirstOpenTime();

    var day = await getDay();
    var date = formatDate(DateTime.fromMillisecondsSinceEpoch(_model.firstOpenTime), ['yyyy', 'mm', 'dd']);

    return '$date-$day';
  }
}
