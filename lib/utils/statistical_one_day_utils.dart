import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/time_util.dart' as timeUtil;
import 'package:flutter/cupertino.dart';

///统计一天里用户触发事件的总和的工具类
class StatisticalOneDayUtils {
  static StatisticalOneDayUtils get instance => _getInstance();

  static late StatisticalOneDayUtils _instance;

  static StatisticalOneDayUtils _getInstance() {
    if (_instance == null) {
      _instance = StatisticalOneDayUtils._();
    }
    return _instance;
  }

  StatisticalOneDayUtils._();

  ///增加一次激励记录
  Future addRewardCount() async {
    var check = await _checkToday();
    //此时已过时间
    if (check) {
      await _pushData();
      await _addCount(SharedPreferencesKeys.oneDayRewardCount);
    } else {
      debugPrint("addRewardCount");
      await _addCount(SharedPreferencesKeys.oneDayRewardCount);
    }
  }

  ///增加一次通过关卡记录
  Future addPassLevelCount() async {
    var check = await _checkToday();
    //此时已过时间
    if (check) {
      await _pushData();
      await _addCount(SharedPreferencesKeys.oneDayPassLevel);
    } else {
      debugPrint("addPassLevelCount");
      await _addCount(SharedPreferencesKeys.oneDayPassLevel);
    }
  }

  ///进入App
  Future enterApp() async {
    var sp = await SpUtil.instance;
    var pushTime = sp.getInt(SharedPreferencesKeys.pushTime);
    if (pushTime == null) {
      sp.putInt(SharedPreferencesKeys.pushTime, timeUtil.nowTime);
    }

    var check = await _checkToday();
    if (check) {
      await _pushData();

      //新的一天归零
      sp.putInt(SharedPreferencesKeys.petWelcomeCount, 0);
    }
  }

  Future _addCount(String key) async {
    var spUtil = await SpUtil.instance;
    var count = spUtil.getInt(key) ?? 0;
    spUtil.putInt(key, count + 1);
  }

  ///重置记录
  Future _resetCount() async {
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.oneDayRewardCount, 0);
    spUtil.putInt(SharedPreferencesKeys.oneDayPassLevel, 0);
    spUtil.putInt(SharedPreferencesKeys.pushTime, timeUtil.nowTime);
    var day = spUtil.getInt(SharedPreferencesKeys.pushDay) ?? 1;
    spUtil.putInt(SharedPreferencesKeys.pushDay, day + 1);
  }

  ///检查时间
  Future<bool> _checkToday() async {
    var check = await timeUtil.checkToday(SharedPreferencesKeys.pushTime, 0);
    debugPrint("check: $check");
    return check;
  }

  ///上传数据
  Future _pushData() async {
    debugPrint("pushData");
    var spUtil = await SpUtil.instance;

    ///上传数据
    var rewardCount = spUtil.getInt(SharedPreferencesKeys.oneDayRewardCount) ?? 0;
    var passCount = spUtil.getInt(SharedPreferencesKeys.oneDayPassLevel) ?? 0;
    var pushDay = spUtil.getInt(SharedPreferencesKeys.pushDay) ?? 1;
    umengEvent(name: "one_day_reward_count", label: "${pushDay}_$rewardCount");
    umengEvent(name: "one_day_pass_count", label: "${pushDay}_$passCount");
    umengEvent(name: "one_day_reward_and_pass_count", label: "${pushDay}_${passCount}_$rewardCount");

    ///重置参数
    await _resetCount();
  }
}
