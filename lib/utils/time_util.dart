import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';

const int oneDay = 24 * 60 * 60;

String get nowTime => "${(DateTime.now().millisecondsSinceEpoch / 1000).floor()}";

Future<bool> validTimeInterval() async {
  var spUtil = await SpUtil.instance;

  var curIndex = spUtil.getInt(SharedPreferencesKeys.signInDay) ?? 0;
  //第7天已签到则直接返回false
  if (curIndex == 7) {
    return false;
  }

  var signTime = spUtil.getString(SharedPreferencesKeys.signInTime) ?? "${int.parse(nowTime) - oneDay}";
  var difference = int.parse(nowTime) - int.parse(signTime);
  if (difference >= oneDay) {
    return true;
  } else {
    return false;
  }
}
