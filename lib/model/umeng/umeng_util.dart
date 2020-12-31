import 'dart:io';

import 'package:bestBrain/config/build_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_device_locale/flutter_device_locale.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:bestBrain/utils/analytics_helper.dart' as Analytics;

const appid_android = '5ef2f6c8895cca02380001b2';
const appid_ios = '5ef2f6e00cafb233420000d8';

initUmeng() {
  FlutterUmplus.init(
    Platform.isIOS ? appid_ios : appid_android,
    channel: Platform.isIOS ? 'AppStore' : 'Google',
    reportCrash: true,
    logEnable: inProduction ? false : true,
    encrypt: true,
  );
}

umengEventLocale({@required String name, Map<String, String> map}) async {
  var locale = await DeviceLocale.getCurrentLocale();
  var localeString = locale?.toString() ?? 'unknown';
  var newMap = map ?? {};
  newMap.putIfAbsent('locale', () => localeString);

  umengEvent(name: name, map: newMap);
}

umengEvent({@required String name, String label, Map<String, String> map, VoidCallback onNext}) {
  assert(name != null);

  var parameters;

  if (map != null) {
    parameters = map;
  } else if (label != null) {
    parameters = {'lable': label};
  }

  debugPrint('---->   um event name:$name map: $parameters');

  assert('custom_$name'.length < 40, '事件名太长，Firebase无法上传，最长40个，当前长度：${'custom_$name'.length}, name: $name');

  if (!isRelease) {
    debugPrint('测试版 不上传友盟事件');
    return;
  }

  Analytics.analytics.logEvent(name: 'custom_$name', parameters: parameters);
//  FacebookConfig.instance.logEvent('custom_$name', parameters: parameters);

  FlutterUmplus.event(name, label: label, map: parameters);

  if (onNext != null) onNext();
}

analyticsEvent({@required String name, String label, Map<String, String> map}) {
  assert(name != null);

  var parameters;

  if (map != null) {
    parameters = map;
  } else if (label != null) {
    parameters = {'lable': label};
  }

  debugPrint('---->   analyticsEvent:$name map: $parameters');

  assert('custom_$name'.length < 40, '事件名太长，Firebase无法上传，最长40个，当前长度：${'custom_$name'.length}, name: $name');
  Analytics.analytics.logEvent(name: '$name', parameters: parameters);
}

class UmengFlag {
  ///游戏里第一次激励广告
  static final String rewardRangeItem = "rewardRangeItem";

  ///游戏里第二次激励广告
  static final String rewardAnswerItem = "rewardAnswerItem";

  ///单纯看激励广告
  static final int rewardItem = 2;

  ///第一次显示道具
  static final String showRangeItem = "showRangeItem";

  ///第二次显示道具
  static final String showAnswerItem = "showAnswerItem";

  ///第三次跳过道具
  static final String skipItem = "skipItem";
}
