import 'dart:io';

import 'package:bestBrain/config/build_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:bestBrain/utils/analytics.dart' as Analytics;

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

umengEvent({@required String name, String label, VoidCallback onNext}) {
  assert(name != null);

  debugPrint('---->   um event name:$name label:$label');

  FlutterUmplus.event(name, label: label);
  Analytics.analytics.logEvent(name: 'custom_$name', parameters: {'label': label});

  if (onNext != null) onNext();
}

//umengEvent({@required String name, String label, Map<String, String> map, VoidCallback onNext}) {
//  assert(name != null);
//
//  debugPrint('---->   um event name:$name label:$label');
//
//  var parameters;
//
//  if (map != null) {
//    parameters = map;
//  } else if (label != null) {
//    parameters = {'lable': label};
//  }
//
//  Analytics.analytics.logEvent(name: 'custom_$name', parameters: parameters);
////  FacebookConfig.instance.logEvent('custom_$name', parameters: parameters);
//
//  FlutterUmplus.event(name, label: label, map: map);
//
//  if (onNext != null) onNext();
//}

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
