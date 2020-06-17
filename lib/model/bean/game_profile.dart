import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

///游戏配置文件
class GameProfileBean {
  ///该题的答案
  final String answer;

  ///正常情况下的动效文件
  final String normalEffect;

  ///过关后的动效文件
  final String successEffect;

  ///当前关卡的画笔颜色
  final Color drawColor;

  ///当前画画的范围。
  final RectScope rectScope;

  GameProfileBean(
      this.answer, this.normalEffect, this.successEffect, this.rectScope, this.drawColor);

  @override
  String toString() {
    return 'GameProfileBean{answer: $answer, normalEffect: $normalEffect, successEffect: $successEffect, drawColor: $drawColor, rectScope: $rectScope}';
  }
}

class RectScope {
  final double left;
  final double top;
  final double width;
  final double height;

  RectScope(this.left, this.top, this.width, this.height);

  @override
  String toString() {
    return 'RectScope{left: $left, top: $top, width: $width, height: $height}';
  }
}

final UnmodifiableListView gameProfileList = UnmodifiableListView<GameProfileBean>([
  GameProfileBean("apple", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("baseball", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("bear", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("bench", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("binoculars", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("book", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("chair", "", "", RectScope(100, 100, 200, 200), Colors.blue),
  GameProfileBean("cooler", "", "", RectScope(100, 100, 200, 200), Colors.blue),
]);
