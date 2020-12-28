import 'package:bestBrain/model/bean/game_profile_bean.dart';
// import 'dart:developer' as developer;

class UmengLevelHelper {
  static void generateLevel(List<GameProfileBean> gameNormalList) async {
    StringBuffer sb = StringBuffer();
    for (int i = 0; i < gameNormalList.length; i++) {
      var gameBean = gameNormalList[i];
      var tag;
      if (gameBean is GameProfileBean) {
        tag = gameBean.umentTag;
      }
      if (tag != null) sb.write("$tag,");
    }
    // developer.log("level --> ${sb.toString()}");
  }
}
