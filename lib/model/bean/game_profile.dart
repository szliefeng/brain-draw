import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

///游戏配置文件
class GameProfileBean {
  ///该题的答案
  final List<String> answer;

  ///正常情况下的动效文件
  final String animationEffect;

  ///当前关卡的画笔颜色
  final Color drawColor;

  ///当前关卡答案的颜色
  final Color answerColor;

  ///当前画画的范围。
  final RectScope rectScope;

  ///这一关的提示图片
  final String tipAnswer;

  GameProfileBean(this.answer, this.animationEffect, this.rectScope, this.tipAnswer, this.drawColor, this.answerColor);

  @override
  String toString() {
    return 'GameProfileBean{answer.txt: $answer, animationEffect: $animationEffect, drawColor: $drawColor, answerColor: $answerColor tipAnswer: $tipAnswer rectScope: $rectScope}';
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

final UnmodifiableListView<GameProfileBean> gameProfileList = UnmodifiableListView<GameProfileBean>([
  GameProfileBean(["apple"], "assets/animations/apple.flr", RectScope(133, 24, 200, 200), "assets/answers/apple.png",
      Color(0xffFF0000), Colors.black),
  GameProfileBean(["sun"], "assets/animations/sun.flr", RectScope(152, 19, 205, 205), "assets/answers/sun.png",
      Color(0xffFF7F00), Color(0xffD9D9D9)),
  GameProfileBean(["lightning"], "assets/animations/lightning_normal.png", RectScope(53, 14, 255, 255),
      "assets/answers/lightning.png", Color(0xffFFB100), Color(0xffD9D9D9)),
  GameProfileBean(["birthday cake"], "assets/animations/cake_normal.png", RectScope(53, 127, 255, 255),
      "assets/answers/cake.png", Color(0xff925717), Color(0xff00FF45)),
  GameProfileBean(["tooth", "square"], "assets/animations/tooth_normal.png", RectScope(27, 97, 255, 255),
      "assets/answers/tooth.png", Color(0xffFFB100), Color(0xffD9D9D9)),
  GameProfileBean(["pillow", "square"], "assets/animations/pillow_normal.png", RectScope(108, 130, 255, 255),
      "assets/answers/pillow.png", Color(0xffFFB208), Color(0xffB9B9B9)),
  GameProfileBean(["banana"], "assets/animations/banana_normal.png", RectScope(96, 137, 255, 255),
      "assets/answers/banana.png", Color(0xffFFB208), Color(0xff727272)),
  GameProfileBean(["rain"], "assets/animations/rain_normal.png", RectScope(53, 14, 255, 255), "assets/answers/rain.png",
      Color(0xff0089FF), Color(0xffD9D9D9)),
  GameProfileBean(["cup"], "assets/animations/cup_normal.png", RectScope(53, 71, 255, 255), "assets/answers/cup.png",
      Color(0xffFFB616), Color(0xff727272)),
  GameProfileBean(["wine glass"], "assets/animations/wine_glass_normal.png", RectScope(86, 165, 255, 255),
      "assets/answers/wine_glass.png", Color(0xffFF2B73), Color(0xff727272)),
  GameProfileBean(["basketball"], "assets/animations/basketball_normal.png", RectScope(53, 71, 255, 255),
      "assets/answers/basketball.png", Color(0xffD90000), Color(0xffD9D9D9)),
  GameProfileBean(["moon", "circle"], "assets/animations/moon_normal.png", RectScope(22, 44, 255, 255),
      "assets/answers/moon.png", Color(0xffFFD800), Color(0xff727272)),
  GameProfileBean(["television", "square"], "assets/animations/television_normal.png", RectScope(20, 106, 255, 255),
      "assets/answers/television.png", Color(0xff000000), Color(0xff727272)),
  GameProfileBean(["wristwatch"], "assets/animations/wristwatch_normal.png", RectScope(104, 0, 255, 255),
      "assets/answers/wristwatch.png", Color(0xffFFD800), Color(0xffFF0000)),
  GameProfileBean(["scissors"], "assets/animations/scissors_normal.png", RectScope(0, 0, 255, 255),
      "assets/answers/scissors.png", Color(0xffFF0000), Color(0xff000000)),
  GameProfileBean(["jail"], "assets/animations/jail_normal.png", RectScope(82, 49, 255, 255), "assets/answers/jail.png",
      Color(0xff000000), Color(0xffFF0000)),
  GameProfileBean(["alarm clock"], "assets/animations/alarm_clock_normal.png", RectScope(108, 88, 255, 255),
      "assets/answers/alarm_clock.png", Color(0xffFF0000), Color(0xffd9d9d9)),
  GameProfileBean(["nose"], "assets/animations/nose_normal.png", RectScope(92, 127, 176, 176),
      "assets/answers/nose.png", Color(0xffFFB616), Color(0xffd6d6d6)),
  GameProfileBean(["tennis racquet"], "assets/animations/tennis_racquet_normal.png", RectScope(102, 20, 255, 255),
      "assets/answers/tennis_racquet.png", Color(0xff3F8DD6), Color(0xffd6d6d6)),
  GameProfileBean(["mouth", "banana", "boomerang", "canoe"], "assets/animations/mouth_normal.png",
      RectScope(92, 127, 176, 176), "assets/answers/mouth.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["toothpaste"], "assets/animations/toothpaste_normal.png", RectScope(105, 56, 255, 255),
      "assets/answers/toothpaste.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["sock"], "assets/animations/sock_normal.png", RectScope(41, 88, 255, 255), "assets/answers/sock.png",
      Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["traffic light", "circle"], "assets/animations/traffic_light_normal.png", RectScope(47, 5, 255, 255),
      "assets/answers/traffic_light.png", Color(0xffFBD42F), Color(0xffd6d6d6)),
]);
