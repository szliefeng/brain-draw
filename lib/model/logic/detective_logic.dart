import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class DetectiveLogic {
  DetectiveModel _model;

  Timer _tipTimer;

  DetectiveLogic(this._model);

  Future getClueData() async {
    //模拟 获取当前关卡的线索
    await Future.delayed(const Duration(milliseconds: 50));

    _model.clueList = [
      '特征描述1',
      '特征描述2',
      '特征描述3',
    ];

    _delayChangeTipText(_model.clueList[_model.index], const Duration(milliseconds: 350));
  }

  void onNext() {
    if (_model.index >= _model.clueList.length - 1) return;

    _model.index++;
    _delayChangeTipText(_model.clueList[_model.index], const Duration(milliseconds: 500));
    _model.refresh();
  }

  void onComplete() {
    _delayChangeTipText('找找是哪个', const Duration(milliseconds: 1000));

    _model.peopleChooseModel.logic.init(_model.clueList);

    _startAnim();
  }

  void _startAnim() {
    RenderBox renderBox = _model.contentKey.currentContext.findRenderObject();
    //去掉底部安全距离 banner高度 一半 再往上移15
    var targetY = (renderBox.size.height - MediaQueryData.fromWindow(window).padding.bottom - (Device.get().isTablet ? 100 : 50)) / 2 - 15;
    var targetScale = 0.66;

    var duration = const Duration(seconds: 1);

    _model.sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, targetY)),
          from: Duration.zero,
          to: duration,
          tag: 'offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: 1.0, end: targetScale),
          from: Duration.zero,
          to: duration,
          tag: 'scale',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(MediaQueryData.fromWindow(window).size.width, 0), end: Offset.zero),
          from: Duration.zero,
          to: duration,
          tag: 'offset_people',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: 0.0, end: 1.0),
          from: Duration.zero,
          to: const Duration(milliseconds: 150),
          tag: 'opacity_hand',
          curve: Curves.ease,
        )
        .animate(_model.animController);

    _model.refresh();

    _model.animController.forward();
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
