import 'dart:async';
import 'dart:math';

import 'package:bestBrain/model/provider/random_translate_model.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';

class RandomTranslateLogic {
  RandomTranslateModel _model;

late   Timer _timer;

  RandomTranslateLogic(this._model);

  void initListener() {
    var random = Random();
    _model.animController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _timer?.cancel();
        _timer = Timer(Duration(seconds: random.nextInt(3) + 1), () => updateAnim());
      }
    });
  }

  void updateAnim({bool refresh = true}) {
    var random = Random();

    var currentOffset = _model.offsetAnimation?.value ?? Offset.zero;

    // -10 ~ 10
    var targetX = random.nextDouble() * 20.tws_1_5 - 10.tws_1_5;
    var targetY = random.nextDouble() * 20.tws_1_5 - 10.tws_1_5;
    var targetOffset = Offset(targetX, targetY);

    var distanceSquared = (targetOffset - currentOffset).distanceSquared;

    int time = sqrt(distanceSquared).toInt() * 200;

    debugPrint('time: $time');

    if (time <= 0) time = 10;

    var sequenceAnimation = SequenceAnimationBuilder()
        .addAnimatable(
          animatable: Tween<Offset>(begin: currentOffset, end: targetOffset),
          from: Duration.zero,
          to: Duration(milliseconds: time),
          tag: 'offset',
        )
        .animate(_model.animController);

    _model.offsetAnimation = sequenceAnimation['offset'] as Animation<Offset>;
    if (refresh) _model.refresh();

    _model.animController.forward(from: 0);
  }

  void dispose() {
    _timer?.cancel();
  }
}
