import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'dart:developer' as developer;

class UmengLevelHelper {
  static void generateUserAnswer(List<BaseGameBean> gameNormalList) async {
    StringBuffer sb = StringBuffer();

    var set = Set.identity();
    for (int i = 0; i < gameNormalList.length; i++) {
      var gameBean = gameNormalList[i];
      if (gameBean is GameProfileBean) {
        final list = gameBean.answer;
        for (var s in list!) {
          set.add(s);
        }
      }
    }

    for (var s in set) {
      sb.write('$s,');
    }
    developer.log("level --> ${sb.toString()}");
  }

  static void generateRemoteLevel(List<BaseGameBean> gameNormalList) async {
    StringBuffer sb = StringBuffer();

    var set = Set.identity();
    for (int i = 0; i < gameNormalList.length; i++) {
      var gameBean = gameNormalList[i];
      final umengTag = gameBean.umentTag;
      set.add(umengTag);
    }

    for (var s in set) {
      sb.write('$s,');
    }
    developer.log("level --> ${sb.toString()}");
  }
}
