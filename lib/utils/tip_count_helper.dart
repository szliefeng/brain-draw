import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';

class TipCountHelper {
  static Future<int> getTipCount() async {
    var spUtil = await SpUtil.instance;
    return spUtil.getInt(SharedPreferencesKeys.tipCount) ?? 0;
  }

  static void addTipCount(int count) async {
    var spUtil = await SpUtil.instance;
    var tipCount = spUtil.getInt(SharedPreferencesKeys.tipCount) ?? 0;
    spUtil.putInt(SharedPreferencesKeys.tipCount, tipCount + count);
  }

  static Future<bool> reduceTipCount(int reduce) async {
    var spUtil = await SpUtil.instance;
    var count = spUtil.getInt(SharedPreferencesKeys.tipCount) ?? 0;
    if (count - reduce >= 0) {
      spUtil.putInt(SharedPreferencesKeys.tipCount, count - reduce);
      return true;
    }
    return false;
  }
}
