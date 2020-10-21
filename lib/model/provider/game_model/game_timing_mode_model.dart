import 'package:bestBrain/dialog/timing_up_dialog.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';
import 'package:quiver/async.dart';

class GameTimingModeModel extends ChangeNotifier {
  ///计时模式的关卡
  List<int> timingList = [20, 28, 33, 45, 60];

  ///是否显示计时器
  bool showTiming = false;

  int countTimer = 0;

  ///时间结束
  bool isTimeEnd = false;

  CountdownTimer _hideTimingTimer;

  void cancelHideLevelTitleTimer(bool isRefresh) {
    _hideTimingTimer?.cancel();

    if (isRefresh) {
      showTiming = false;
      countTimer = 0;
      notifyListeners();
    }
  }

  ///重置[showTiming] 为false
  void resetTimingLevelTitle(BuildContext context, int level) {
    showTiming = false;
    _hideTimingTimer?.cancel();

    if (timingList.contains(level + 1)) {
      _startTiming(context);
    }
    notifyListeners();
  }

  void _startTiming(BuildContext context) {
    showTiming = true;
    isTimeEnd = false;
    countTimer = gameTimingTime;

    //60s倒计时
    _hideTimingTimer = CountdownTimer(Duration(seconds: gameTimingTime), Duration(seconds: 1));
    _hideTimingTimer.listen((event) {
      countTimer -= 1;
      notifyListeners();
    }, onDone: () {
      debugPrint("onDone ${countTimer}");
      if (countTimer == 0) {
        isTimeEnd = true;
        notifyListeners();
        showTimingUpDialog(context, againClick: () {
          _startTiming(context);
          notifyListeners();
        });
      } else {
        showTiming = false;
        countTimer = 0;
        notifyListeners();
      }
    });
  }

  @override
  void dispose() {
    cancelHideLevelTitleTimer(false);
    super.dispose();
  }
}
