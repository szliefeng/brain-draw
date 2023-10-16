import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

const int oneDay = 24 * 60 * 60;

int get nowTime => DateTime.now().millisecondsSinceEpoch;

///24小时
Future<bool> validTimeInterval() async {
  var spUtil = await SpUtil.instance;

  var curIndex = spUtil.getInt(SharedPreferencesKeys.signInDay) ?? 0;
  //第7天已签到则直接返回false
  if (curIndex == 7) {
    return false;
  }

  var signTime = spUtil.getInt(SharedPreferencesKeys.signInTime) ?? nowTime - oneDay;
  var difference = nowTime - signTime;
  if (difference >= oneDay) {
    return true;
  } else {
    return false;
  }
}

///0点一过
Future<bool> checkSignInToday() async {
  SpUtil sp = await SpUtil.instance;

  var curIndex = sp.getInt(SharedPreferencesKeys.signInDay) ?? 0;
  //第7天已签到则直接返回false
  if (curIndex == 7) {
    return false;
  }
  return await checkToday(SharedPreferencesKeys.signInTime, 0);
}

Future<bool> checkToday(String key, int defaultValue) async {
  SpUtil sp = await SpUtil.instance;
  int lastDayDate = sp.getInt(key) ?? defaultValue;
  int currentTime = DateTime.now().millisecondsSinceEpoch;

  debugPrint("lastDayDate --> $lastDayDate");

  //当地时区offset
  int timeZoneOffsetMilliseconds = DateTime.now().timeZoneOffset.inMilliseconds;

  //转成day
  int lastDay = (lastDayDate + timeZoneOffsetMilliseconds) ~/ (1000 * 60 * 60 * 24);
  int currentDay = (currentTime + timeZoneOffsetMilliseconds) ~/ (1000 * 60 * 60 * 24);

  int differenceDays = currentDay - lastDay;

  debugPrint("differenceDays --> $differenceDays");

  if (differenceDays > 0) {
    ///已过0点
    return true;
  } else {
    return false;
  }
}


Future<int> getDifferenceDays(String key, int defaultValue) async {
  SpUtil sp = await SpUtil.instance;
  int lastDayDate = sp.getInt(key) ?? defaultValue;
  int currentTime = DateTime.now().millisecondsSinceEpoch;

  debugPrint("lastDayDate --> $lastDayDate");

  //当地时区offset
  int timeZoneOffsetMilliseconds = DateTime.now().timeZoneOffset.inMilliseconds;

  //转成day
  int lastDay = (lastDayDate + timeZoneOffsetMilliseconds) ~/ (1000 * 60 * 60 * 24);
  int currentDay = (currentTime + timeZoneOffsetMilliseconds) ~/ (1000 * 60 * 60 * 24);

  int differenceDays = currentDay - lastDay;

  debugPrint("differenceDays --> $differenceDays");

  return differenceDays;
}