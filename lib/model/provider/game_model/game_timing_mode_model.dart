import 'dart:async';

import 'package:bestBrain/dialog/timing_up_dialog.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:flutter/material.dart';

class GameTimingModeModel extends ChangeNotifier {
  ///计时模式的关卡
  List<int> timingList = [9];

  ///是否显示计时器
  bool showTiming = false;

  int countTimer = 0;

  ///时间结束
  bool isTimeEnd = false;

  Timer _hideTimingTimer;

  ///是否是计时模式
  bool _isTimingMode = false;

  GameModel _gameModel;

  void setGameModel(GameModel model) {
    this._gameModel = model;
  }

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
  void resetTimingLevelTitle(BuildContext context, int level, bool isNewLevel) async{
    showTiming = false;
    _hideTimingTimer?.cancel();

    if (timingList.contains(level + 1) && isNewLevel) {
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
      if (countTimer <= 1) {
        cancelHideLevelTitleTimer(false);
        isTimeEnd = true;
        notifyListeners();

        _gameModel.gameLevelTitleModel.showSwitchLevel();
        Future.delayed(Duration(seconds: 2), () {
          _startTiming(context, gameTimingTime);
          _gameModel.resetGameBean();
        });
      } else {
        countTimer --;
        notifyListeners();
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
