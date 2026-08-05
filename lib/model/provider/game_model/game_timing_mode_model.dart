import 'dart:async';

import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:flutter/material.dart';

class GameTimingModeModel extends ChangeNotifier {
  ///是否显示计时器
  bool showTiming = false;

  int countTimer = 0;

  ///时间结束
  bool isTimeEnd = false;

late   Timer? _hideTimingTimer;

  ///是否是计时模式
  bool _isTimingMode = false;

late   GameModel _gameModel;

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
  void resetTimingLevelTitle(BuildContext context, int level, bool isNewLevel) {
    showTiming = false;
    _hideTimingTimer?.cancel();

    if (_gameModel.baseGame.remoteConfigModel.timingLevelList.contains('${level + 1}') && isNewLevel) {
      _isTimingMode = true;
      Future.delayed(Duration(seconds: 1), () {
        _gameModel.baseGame.gameLevelTitleModel.showTimingTip();
      });
      _startTiming(context, gameTimingTime);
    } else {
      _isTimingMode = false;
    }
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

        _gameModel.baseGame.gameLevelTitleModel.showSwitchLevel();
        Future.delayed(Duration(seconds: 2), () {
          _startTiming(context, gameTimingTime);
          _gameModel.baseGame.restartGame();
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
