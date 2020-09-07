import 'dart:async';

import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';

class NoOperationModel extends ChangeNotifier {

  Timer _noOperationTimer;

  bool _isNoOperation = false;

  bool get isNoOperation => _isNoOperation;

  ///画笔的次数
  int _drawStrokeNum = 0;

  int get drawStrokeNum => _drawStrokeNum;

  void initStrokeNum(){
    _drawStrokeNum = 0;
    notifyListeners();
  }

  void addStrokeNum(){
    _drawStrokeNum ++;
  }

  void noOperationShake({VoidCallback onNext}){
    ///5秒无操作
    _noOperationTimer = Timer(Duration(seconds: noOperationTime), () {
      onNext();
      _isNoOperation = true;
      notifyListeners();
    });
  }

  void cancelNoOperationTimer() {
    _isNoOperation = false;
    _noOperationTimer?.cancel();
  }

  @override
  void dispose() {
    _noOperationTimer?.cancel();
    super.dispose();
  }
}
