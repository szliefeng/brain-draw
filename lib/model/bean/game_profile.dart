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

  ///这一关的提示图片
  final String tipAnswer;

  GameProfileBean(this.answer, this.animationEffect, this.rectScope, this.tipAnswer, this.drawColor);

  @override
  String toString() {
    return 'GameProfileBean{answer: $answer, animationEffect: $animationEffect, drawColor: $drawColor, tipAnswer: $tipAnswer rectScope: $rectScope}';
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
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(133, 24, 200, 200),"assets/answers/apple_answer.png", Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(160, 0, 200, 200),"assets/answers/sun_answer.png", Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(133, 24, 200, 200),"assets/answers/apple_answer.png", Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(160, 0, 200, 200),"assets/answers/sun_answer.png", Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(133, 24, 200, 200),"assets/answers/apple_answer.png", Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(160, 0, 200, 200),"assets/answers/sun_answer.png", Colors.yellow),
  GameProfileBean("apple", "assets/animations/apple.flr", RectScope(133, 24, 200, 200),"assets/answers/apple_answer.png", Colors.red),
  GameProfileBean("sun", "assets/animations/sun.flr", RectScope(160, 0, 200, 200),"assets/answers/sun_answer.png", Colors.yellow),
]);
