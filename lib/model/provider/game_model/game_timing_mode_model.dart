import 'dart:async';

import 'package:bestBrain/dialog/timing_up_dialog.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';

class GameTimingModeModel extends ChangeNotifier {
  ///计时模式的关卡
  List<int> timingList = [20];

  ///是否显示计时器
  bool showTiming = false;

  int countTimer = 0;

  ///时间结束
  bool isTimeEnd = false;

  Timer _hideTimingTimer;

  ///是否是计时模式
  bool _isTimingMode = false;

  void cancelHideLevelTitleTimer(bool isRefresh) {
    _hideTimingTimer?.cancel();
    _hideTimingTimer = null;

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
      _isTimingMode = true;
      _startTiming(context, gameTimingTime);
    } else {
      _isTimingMode = false;
    }
    notifyListeners();
  }

  void _startTiming(BuildContext context, int time) {
    debugPrint("_startTiming");

    showTiming = true;
    isTimeEnd = false;
    countTimer = time;
    cancelHideLevelTitleTimer(false);
    notifyListeners();

    _hideTimingTimer = Timer.periodic(Duration(seconds: 1), (timer) {
      countTimer -= 1;
      notifyListeners();

      if (countTimer == 0) {
        isTimeEnd = true;
        notifyListeners();
        showTimingUpDialog(context, againClick: () {
          _startTiming(context, gameTimingTime);
        });
      }
    });
  }

  void pause() {
    if (_isTimingMode) {
      cancelHideLevelTitleTimer(false);
    }
  }

  void start(BuildContext context) {
    if (_isTimingMode) {
      _startTiming(context, countTimer);
    }
  }

  @override
  void dispose() {
    cancelHideLevelTitleTimer(false);
    super.dispose();
  }
}
