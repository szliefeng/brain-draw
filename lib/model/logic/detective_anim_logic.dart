import 'dart:ui';

import 'package:bestBrain/model/provider/detective_anim_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

const double DownScale = 0.76;
const double PeopleScale = 1.2;

class DetectiveAnimLogic {
  DetectiveAnimModel _model;

  DetectiveAnimLogic(this._model);

  void startMoveInAnim() {
    var duration = const Duration(seconds: 1);

    var sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: _model.offsetAnim.value, end: Offset.zero),
          from: Duration.zero,
          to: duration,
          tag: 'offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: _model.scaleAnim.value, end: 1.0),
          from: Duration.zero,
          to: duration,
          tag: 'scale',
          curve: Curves.ease,
        )
        .addAnimatable(
          // animatable: Tween<Offset>(begin: _model.offsetPeopleAnim.value, end: Offset(MediaQueryData.fromWindow(window).size.width, 0)),
          animatable: Tween<Offset>(begin: _model.offsetPeopleAnim.value, end: Offset.zero),
          from: Duration.zero,
          to: duration,
          tag: 'offset_people',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: _model.scalePeopleAnim.value, end: 1.0),
          from: Duration.zero,
          to: duration,
          tag: 'scale_people',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: 0.0, end: 0.0),
          from: duration - const Duration(milliseconds: 150),
          to: duration,
          tag: 'opacity_hand',
          curve: Curves.ease,
        )
        .animate(_model.moveInController);

    _model.offsetAnim = sequenceAnimation['offset'];
    _model.scaleAnim = sequenceAnimation['scale'];
    _model.offsetPeopleAnim = sequenceAnimation['offset_people'];
    _model.scalePeopleAnim = sequenceAnimation['scale_people'];
    _model.opacityHandAnim = sequenceAnimation['opacity_hand'];

    _model.refresh();

    _model.moveInController.forward(from: 0);
  }

  void reverseMoveOutAnim() {
    _model.moveOutController?.reverse();
  }

  //画板向下移除屏幕外
  void startMoveOutAnim() {
    RenderBox renderBox = _model.paintBoardKey.currentContext.findRenderObject();

    //加上夹子超出的20
    var targetY = renderBox.size.height + 20;

    var data = MediaQueryData.fromWindow(window);
    var peopleTargetY = (data.size.height - data.padding.top - data.padding.bottom - (Device.get().isTablet ? 100 : 50)) / 8;

    var duration = const Duration(seconds: 1);

    var sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: _model.offsetAnim.value, end: Offset(0, targetY)),
          from: Duration.zero,
          to: duration,
          tag: 'offset',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween<Offset>(begin: _model.offsetPeopleAnim.value, end: Offset(0, peopleTargetY)),
          from: Duration.zero,
          to: duration,
          tag: 'offset_people',
          curve: Curves.ease,
        )
        .addAnimatable(
          animatable: Tween(begin: 1.0, end: PeopleScale),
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

    _model.moveOutController?.forward(from: 0);
  }

  //画板全屏移到下方
  void startMoveDownAnim() {
    RenderBox renderBox = _model.paintBoardKey.currentContext.findRenderObject();
    //去掉底部安全距离 banner高度 一半 再往上移5
    var targetY = (renderBox.size.height - MediaQueryData.fromWindow(window).padding.bottom - (Device.get().isTablet ? 100 : 50)) / 2 - 5;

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
          animatable: Tween(begin: 1.0, end: DownScale),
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

    _model.moveDownController?.forward(from: 0);
  }
}
