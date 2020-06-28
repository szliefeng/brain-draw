import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';

class TipCountHelper {

  static void addTipCount(int count) async {
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.tipCount, spUtil.getInt(SharedPreferencesKeys.tipCount) ?? 0 + count);
  }

  static Future<bool> reduceTipCount() async {
    var spUtil = await SpUtil.instance;
    var count = spUtil.getInt(SharedPreferencesKeys.tipCount) ?? 0;
    if (count > 0) {
      spUtil.putInt(SharedPreferencesKeys.tipCount, --count);
      return true;
    }
    return false;
  }


}
