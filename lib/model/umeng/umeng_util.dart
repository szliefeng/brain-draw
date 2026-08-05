import 'dart:io';

import 'package:bestBrain/config/build_config.dart';
import 'package:devicelocale/devicelocale.dart';
import 'package:flutter/cupertino.dart';
import 'package:bestBrain/utils/analytics_helper.dart' as Analytics;

const appid_android = '5ef2f6c8895cca02380001b2';
const appid_ios = '5ef2f6e00cafb233420000d8';

initUmeng() {
  // 友盟统计已停用，事件统计统一走 Firebase Analytics（见 umengEvent / umengPay 等）
}

umengEventLocale({required String name, Map<String, String>? map}) async {
  var locale = await Devicelocale.currentLocale;
  var localeString = locale?.toString() ?? 'unknown';
  var newMap = map ?? {};
  newMap.putIfAbsent('locale', () => localeString);

  umengEvent(name: name, map: newMap);
}

umengEvent({required String name, String? label, Map<String, String>? map, VoidCallback? onNext}) {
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

  if (onNext != null) onNext();
}

/// 友盟支付统计的 Firebase 替代
void umengPay(double money, int count, int source) {
  Analytics.analytics
      .logEvent(name: 'umeng_pay', parameters: {'money': money, 'count': count, 'source': source});
}

/// 友盟奖励统计的 Firebase 替代
void umengBonus(double money, int source) {
  Analytics.analytics
      .logEvent(name: 'umeng_bonus', parameters: {'money': money, 'source': source});
}

/// 友盟关卡开始统计的 Firebase 替代
void umengStartLevel(String level) {
  Analytics.analytics.logEvent(name: 'umeng_start_level', parameters: {'level': level});
}

/// 友盟关卡完成统计的 Firebase 替代
void umengFinishLevel(String level) {
  Analytics.analytics.logEvent(name: 'umeng_finish_level', parameters: {'level': level});
}

/// 友盟关卡失败统计的 Firebase 替代
void umengFailLevel(String level) {
  Analytics.analytics.logEvent(name: 'umeng_fail_level', parameters: {'level': level});
}

/// 友盟道具使用统计的 Firebase 替代
void umengUse(String item, int count, int type) {
  Analytics.analytics.logEvent(
      name: 'umeng_use', parameters: {'item': item, 'count': count, 'type': type});
}

analyticsEvent({required String name, String? label, Map<String, String>? map}) {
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
