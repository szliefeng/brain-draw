import 'dart:async';

import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';

class GameDrawTipModel extends ChangeNotifier {
  DrawTipStatus _drawTipStatus = DrawTipStatus.noTip;

  DrawTipStatus get drawTipStatus => _drawTipStatus;

  set drawTipStatus(DrawTipStatus status) {
    _drawTipStatus = status;
    notifyListeners();
  }

  ///表示没有更多的提示
  bool _isNoMoreTip = false;

  bool get isNoMoreTip => _isNoMoreTip;

  Timer _drawTipTimer;

  Timer _noOperationTimer;

  bool _isNoOperation = false;

  bool get isNoOperation => _isNoOperation;

  ///画笔的次数
  int _drawStrokeNum = 0;

  int get drawStrokeNum => _drawStrokeNum;

  bool isShowNeedGuess = false;

  void showNeedGuess() {
    isShowNeedGuess = true;
    notifyListeners();
  }

  void hideNeedGuess({VoidCallback onHide}) {
    isShowNeedGuess = false;
    onHide?.call();
    notifyListeners();
  }

  void initStrokeNum() {
    _drawStrokeNum = 0;
    notifyListeners();
  }

  void addStrokeNum() {
    _drawStrokeNum++;
  }

  void noOperationShake({VoidCallback onNext}) {
    ///5秒无操作
    _noOperationTimer = Timer(Duration(seconds: noOperationShakeTime), () {
      onNext();
      _isNoOperation = true;
      notifyListeners();
    });
  }

  void cancelNoOperationTimer() {
    _isNoOperation = false;
    _noOperationTimer?.cancel();
  }

  void showDrawTip(DrawTipStatus tipStatus) {
    _drawTipTimer?.cancel();
    _drawTipStatus = tipStatus;
    notifyListeners();

    ///2秒过后自动隐藏
    _drawTipTimer = Timer(Duration(milliseconds: 2000), () {
      _drawTipStatus = DrawTipStatus.noTip;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _drawTipTimer?.cancel();
    _noOperationTimer?.cancel();
    super.dispose();
  }
}
