import 'dart:async';

import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/cupertino.dart';

class DetectiveLogic {
  DetectiveModel _model;

  Timer _tipTimer;

  DetectiveLogic(this._model);

  Future getData() async {
    //模拟 获取当前关卡的数据
    await Future.delayed(const Duration(milliseconds: 50));

    _model.list = [
      '特征描述1',
      '特征描述2',
      '特征描述3',
    ];

    _delayChangeTipText(_model.list[_model.index], const Duration(milliseconds: 350));
  }

  void onNext() {
    if (_model.index >= _model.list.length - 1) return;

    _model.index++;
    _delayChangeTipText(_model.list[_model.index], const Duration(milliseconds: 500));
    _model.refresh();
  }

  void onComplete() {
    debugPrint('播放画板缩小动效');
    _delayChangeTipText('找找是哪个', const Duration(milliseconds: 1500));
    _model.refresh();
  }

  void _delayChangeTipText(String text, Duration duration) {
    if (duration == Duration.zero) {
      _model.tipText = text;
      _model.refresh();
      return;
    }

    _model.tipText = null;
    _model.refresh();

    _tipTimer?.cancel();
    _tipTimer = Timer(duration, () {
      _model.tipText = text;
      _model.refresh();
    });
  }

  void dispose() {
    _tipTimer?.cancel();
    _tipTimer = null;
  }
}
