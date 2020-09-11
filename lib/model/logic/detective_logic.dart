import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:oktoast/oktoast.dart';

class DetectiveLogic {
  DetectiveModel _model;

  Timer _tipTimer;
  Timer _reChooseTimer;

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

  void onHome() {
    showGameSettingDialog(_model.context, exitGameCall: () {});
  }

  void onNext() {
    if (_model.index >= _model.clueList.length - 1) return;

    _model.index++;
    _delayChangeTipText(_model.clueList[_model.index], const Duration(milliseconds: 500));
    _model.refresh();
  }

  void onChoosePeople() {
    _delayChangeTipText('找找是哪个  4', const Duration(milliseconds: 1000));

    _model.peopleChooseModel.logic.init(_model.clueList);

    _startMoveDownAnim();
  }

  void onComplete(bool status) {
    _model.tipText = null;
    _model.refresh();

    _startMoveOutAnim(onComplete: () {
      _model.completeStatus = status ? CompleteStatus.SUCCESS : CompleteStatus.FAILURE;
      _model.refresh();
    });
  }

  //重新挑人
  void onReChoose(AnimationController controller) async {
    _reverseAnimController(controller).then((value) {
      _model.completeStatus = CompleteStatus.NONE;
      _model.refresh();
    });

    _reverseAnimController(_model.moveOutController);

    _reChooseTimer?.cancel();
    _reChooseTimer = Timer(const Duration(milliseconds: 500), () {
      _model.peopleChooseModel.logic.onReChoose();
    });
  }

  //不用谢谢  重新开始画特征
  void onNoThanks(AnimationController controller) async {
    await _reverseAnimController(controller);

    _model.completeStatus = CompleteStatus.NONE;
    _model.refresh();

    showToast('效果还没做');
  }

  Future _reverseAnimController(AnimationController controller) {
    var complete = Completer();

    var statusListener;
    statusListener = (AnimationStatus status) {
      if (status == AnimationStatus.dismissed) {
        controller.removeStatusListener(statusListener);

        complete.complete();
      }
    };

    controller.addStatusListener(statusListener);
    controller.reverse();

    return complete.future;
  }

  //画板向下移除屏幕外
  void _startMoveOutAnim({VoidCallback onComplete}) {
    RenderBox contentRenderBox = _model.contentKey.currentContext.findRenderObject();
    RenderBox renderBox = _model.paintBoardKey.currentContext.findRenderObject();

    var currentY = renderBox.localToGlobal(Offset.zero).dy - contentRenderBox.localToGlobal(Offset.zero).dy;
    var targetY = renderBox.size.height;

    RenderBox peopleRenderBox = _model.peopleKey.currentContext.findRenderObject();
    var peopleTargetY = peopleRenderBox.size.height / 8;

    var duration = const Duration(seconds: 1);

    var sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset(0, currentY), end: Offset(0, targetY)),
          from: Duration.zero,
          to: duration,
          tag: 'offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: Offset.zero, end: Offset(0, peopleTargetY)),
          from: Duration.zero,
          to: duration,
          tag: 'offset_people',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: 1.0, end: 1.2),
          from: Duration.zero,
          to: duration,
          tag: 'scale_people',
          curve: Curves.ease,
        )
        .animate(_model.moveOutController);

    _model.offsetAnim = sequenceAnimation['offset'];
    _model.offsetPeopleAnim = sequenceAnimation['offset_people'];
    _model.scalePeopleAnim = sequenceAnimation['scale_people'];

    _model.refresh();

    _model.moveOutController.forward();

    _model.moveOutController.addStatusListener((status) {
      if (status == AnimationStatus.completed) onComplete?.call();
    });
  }

  //画板全屏移到下方
  void _startMoveDownAnim() {
    RenderBox renderBox = _model.paintBoardKey.currentContext.findRenderObject();
    //去掉底部安全距离 banner高度 一半 再往上移15
    var targetY = (renderBox.size.height - MediaQueryData.fromWindow(window).padding.bottom - (Device.get().isTablet ? 100 : 50)) / 2 - 15;
    var targetScale = 0.66;

    var duration = const Duration(seconds: 1);

    var sequenceAnimation = SequenceAnimationBuilder()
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
        .animate(_model.moveDownController);

    _model.offsetAnim = sequenceAnimation['offset'];
    _model.scaleAnim = sequenceAnimation['scale'];
    _model.offsetPeopleAnim = sequenceAnimation['offset_people'];
    _model.opacityHandAnim = sequenceAnimation['opacity_hand'];

    _model.refresh();

    _model.moveDownController.forward();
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
    _reChooseTimer?.cancel();
    _reChooseTimer = null;
  }
}
