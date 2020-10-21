import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';
import 'package:quiver/async.dart';

class GameTimingModeModel extends ChangeNotifier {
  ///计时模式的关卡
  List<int> timingList = [20, 28, 33, 45, 60];

  ///是否显示计时器
  bool showTiming = false;

  int countTimer;

  CountdownTimer _hideTimingTimer;

  void cancelHideLevelTitleTimer(bool isRefresh) {
    if (isRefresh) {
      showTiming = false;
      countTimer = null;
      notifyListeners();
    }
    _hideTimingTimer?.cancel();
  }

  ///重置[showTiming] 为false
  void resetTimingLevelTitle(int level) {
    showTiming = false;
    _hideTimingTimer?.cancel();

    if (timingList.contains(level + 1)) {
      showTiming = true;
      countTimer = timingTime;

      //3s后隐藏
      _hideTimingTimer = CountdownTimer(Duration(seconds: timingTime), Duration(seconds: 1));
      _hideTimingTimer.listen((event) {
        countTimer -= 1;
        notifyListeners();
      }, onDone: () {
        showTiming = false;
        countTimer = null;
        notifyListeners();
        //TODO 这里需要跳转到失败界面。
      });
    }
    notifyListeners();
  }

  @override
  void dispose() {
    cancelHideLevelTitleTimer(false);
    super.dispose();
  }
}
