import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

///游戏配置文件
class GameProfileBean {
  ///该题的答案
  final String answer;

  ///正常情况下的动效文件
  final String animationEffect;

  ///当前关卡的画笔颜色
  final Color drawColor;

  ///当前画画的范围。
  final RectScope rectScope;

  GameProfileBean(this.answer, this.animationEffect, this.rectScope, this.drawColor);

  @override
  String toString() {
    return 'GameProfileBean{answer: $answer, animationEffect: $animationEffect, drawColor: $drawColor, rectScope: $rectScope}';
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
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(153, 33, 150, 150), Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(192, 13, 150, 150), Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(153, 33, 150, 150), Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(192, 13, 150, 150), Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(153, 33, 150, 150), Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(192, 13, 150, 150), Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(153, 33, 150, 150), Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(192, 13, 150, 150), Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(153, 33, 150, 150), Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(192, 13, 150, 150), Colors.yellow),
]);
