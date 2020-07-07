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

  final Color rangeTextColor;

  ///这一关的友盟标识
  final String umentTag;

  GameProfileBean(this.answer, this.umentTag, this.animationEffect, this.rectScope, this.tipAnswer, this.drawColor,
      this.answerColor,{this.rangeTextColor = Colors.white});

  @override
  String toString() {
    return 'GameProfileBean{answer: $answer, umentTag: $umentTag animationEffect: $animationEffect, drawColor: $drawColor, answerColor: $answerColor tipAnswer: $tipAnswer rectScope: $rectScope}';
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
  GameProfileBean(["apple"], "apple", "assets/animations/apple.flr", RectScope(105, 0, 255, 255),
      "assets/answers/apple.png", Color(0xffFF0000), Colors.black),
  GameProfileBean(["cup", "mug"], "cup", "assets/animations/cup_normal.png", RectScope(167, 119, 176, 176),
      "assets/answers/cup.png", Color(0xffFFB616), Color(0xff727272)),
  GameProfileBean(["nose"], "nose", "assets/animations/nose_normal.png", RectScope(92, 127, 176, 176),
      "assets/answers/nose.png", Color(0xffFFB616), Color(0xffd6d6d6)),
  GameProfileBean(["rain"], "rain", "assets/animations/rain_normal.png", RectScope(53, 11, 255, 255),
      "assets/answers/rain.png", Color(0xff0089FF), Color(0xffD9D9D9)),
  GameProfileBean(["sun"], "sun", "assets/animations/sun.flr", RectScope(105, 0, 255, 255), "assets/answers/sun.png",
      Color(0xffFF7F00), Color(0xffD9D9D9)),
  GameProfileBean(["mouth", "banana", "boomerang", "canoe", "circle"], "mouth", "assets/animations/mouth_normal.png",
      RectScope(92, 127, 176, 176), "assets/answers/mouth.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["birthday cake"], "cake", "assets/animations/cake_normal.png", RectScope(53, 127, 255, 255),
      "assets/answers/cake.png", Color(0xff925717), Color(0xff00FF45)),
  GameProfileBean(["lightning"], "lightning", "assets/animations/lightning_normal.png", RectScope(53, 18, 255, 255),
      "assets/answers/lightning.png", Color(0xffFFB100), Color(0xffD9D9D9)),
  GameProfileBean(["tooth", "square"], "tooth", "assets/animations/tooth_normal.png", RectScope(75, 137, 176, 176),
      "assets/answers/tooth.png", Color(0xffFFB100), Color(0xffD9D9D9)),
  GameProfileBean(["pillow", "square"], "pillow", "assets/animations/pillow_normal.png", RectScope(105, 130, 255, 255),
      "assets/answers/pillow.png", Color(0xffFFB208), Color(0xffB9B9B9)),
  GameProfileBean(["banana"], "banana", "assets/animations/banana_normal.png", RectScope(96, 134, 255, 255),
      "assets/answers/banana.png", Color(0xffFFB208), Color(0xff727272)),
  GameProfileBean(["wine glass"], "wine_glass", "assets/animations/wine_glass_normal.png", RectScope(92, 162, 255, 255),
      "assets/answers/wine_glass.png", Color(0xffFF2B73), Color(0xff727272)),
  GameProfileBean(["basketball"], "basketball", "assets/animations/basketball_normal.png", RectScope(53, 78, 255, 255),
      "assets/answers/basketball.png", Color(0xffD90000), Color(0xffD9D9D9)),
  GameProfileBean(["moon", "circle"], "moon", "assets/animations/moon_normal.png", RectScope(19, 47, 255, 255),
      "assets/answers/moon.png", Color(0xffFFD800), Color(0xff727272)),
  GameProfileBean(["television", "square"], "television", "assets/animations/television_normal.png",
      RectScope(0, 125, 255, 255), "assets/answers/television.png", Color(0xff000000), Color(0xff727272)),
  GameProfileBean(["wristwatch"], "wristwatch", "assets/animations/wristwatch_normal.png", RectScope(105, 41, 255, 255),
      "assets/answers/wristwatch.png", Color(0xffFFD800), Color(0xffFF0000)),
  GameProfileBean(["scissors"], "scissors", "assets/animations/scissors_normal.png", RectScope(27, 36, 176, 176),
      "assets/answers/scissors.png", Color(0xffFF0000), Color(0xff000000)),
  GameProfileBean(["jail"], "jail", "assets/animations/jail_normal.png", RectScope(86, 47, 255, 255),
      "assets/answers/jail.png", Color(0xff000000), Color(0xffFF0000)),
  GameProfileBean(["alarm clock"], "alarm_clock", "assets/animations/alarm_clock_normal.png", RectScope(185, 145, 176, 176),
      "assets/answers/alarm_clock.png", Color(0xffFF0000), Color(0xffd9d9d9)),
  //6月30号添加
  GameProfileBean(["tennis racquet"], "tennis_racquet", "assets/animations/tennis_racquet_normal.png",
      RectScope(102, 20, 255, 255), "assets/answers/tennis_racquet.png", Color(0xff3F8DD6), Color(0xffd6d6d6)),
  GameProfileBean(["toothpaste"], "toothpaste", "assets/animations/toothpaste_normal.png", RectScope(107, 46, 255, 255),
      "assets/answers/toothpaste.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["sock", "shoe", "steak"], "sock", "assets/animations/sock_normal.png", RectScope(47, 88, 255, 255),
      "assets/answers/sock.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["traffic light", "circle"], "traffic_light", "assets/animations/traffic_light_normal.png",
      RectScope(47, 5, 255, 255), "assets/answers/traffic_light.png", Color(0xffFBD42F), Color(0xffd6d6d6)),
  //7月1号添加
  GameProfileBean(["soccer ball"], "soccer_ball", "assets/animations/soccer_ball_normal.png", RectScope(126, 246, 176, 176),
      "assets/answers/soccer_ball.png", Color(0xff7B8890), Color(0xffd6d6d6)),
  GameProfileBean(["belt"], "belt", "assets/animations/belt_normal.png", RectScope(104, 163, 176, 176),
      "assets/answers/belt.png", Color(0xffA55600), Color(0xffd6d6d6)),
  GameProfileBean(["matches", "popsicle", "lollipop"], "matches", "assets/animations/matches_normal.png",
      RectScope(116, 107, 176, 176), "assets/answers/matches.png", Color(0xffFFB208), Color(0xffd6d6d6)),
  GameProfileBean(["skull"], "skull", "assets/animations/skull_normal.png", RectScope(184, 27, 176, 176),
      "assets/answers/skull.png", Color(0xffFFB208), Color(0xffd6d6d6)),
  GameProfileBean(["snowman"], "snowman", "assets/animations/snowman_normal.png", RectScope(11, 75, 255, 255),
      "assets/answers/snowman.png", Color(0xffd6f1ff), Color(0xffd6d6d6),rangeTextColor: Colors.black),
  GameProfileBean(["spoon", "peanut"], "spoon", "assets/animations/spoon_normal.png", RectScope(59, 143, 176, 176),
      "assets/answers/spoon.png", Color(0xffffb208), Color(0xffd6d6d6)),
  GameProfileBean(["ladder"], "ladder", "assets/animations/ladder_normal.png", RectScope(105, 126, 255, 255),
      "assets/answers/ladder.png", Color(0xffcc9c62), Color(0xffd6d6d6)),
  GameProfileBean(["stethoscope"], "stethoscope", "assets/animations/stethoscope_normal.png", RectScope(105, 22, 255, 255),
      "assets/answers/stethoscope.png", Color(0xff9b9b9b), Color(0xffd6d6d6)),
//  GameProfileBean(["toe"], "toe", "assets/animations/toe_normal.png", RectScope(47, 238, 176, 176),
//      "assets/answers/toe.png", Color(0xffffe2c0), Color(0xffd6d6d6)),
  GameProfileBean(["tornado"], "tornado", "assets/animations/tornado_normal.png", RectScope(105, 37, 255, 255),
      "assets/answers/tornado.png", Color(0xffffb208), Color(0xffd6d6d6)),
  GameProfileBean(["vase"], "vase", "assets/animations/vase_normal.png", RectScope(53, 37, 255, 255),
      "assets/answers/vase.png", Color(0xfff8ff99), Color(0xffd6d6d6),rangeTextColor: Colors.black),
  GameProfileBean(["washing machine"], "washing_machine", "assets/animations/washing_machine_normal.png",
      RectScope(18, 76, 255, 255), "assets/answers/washing_machine.png", Color(0xffeaf2e3), Color(0xffd6d6d6),rangeTextColor: Colors.black),
  GameProfileBean(["sword"], "sword", "assets/animations/sword_normal.png", RectScope(137, 60, 176, 176),
      "assets/answers/sword.png", Color(0xffd8f3f3), Color(0xffd6d6d6),rangeTextColor: Colors.black),
  GameProfileBean(["wheel", "soccer ball"], "wheel", "assets/animations/wheel_normal.png", RectScope(22, 215, 176, 176),
      "assets/answers/wheel.png", Color(0xff908485), Color(0xffd6d6d6)),
  //7月2号添加
//  GameProfileBean(["carrot"], "carrot", "assets/animations/carrot_normal.png", RectScope(11, 174, 176, 176),
//      "assets/answers/carrot.png", Color(0xfff88359), Color(0xffd6d6d6)),
  GameProfileBean(["coffee cup", "cup"], "coffee_cup", "assets/animations/coffee_cup_normal.png", RectScope(114, 92, 176, 176),
      "assets/answers/coffee_cup.png", Color(0xffdbe6e5), Color(0xffd6d6d6),rangeTextColor: Colors.black),
  GameProfileBean(["nail", "matches"], "nail", "assets/animations/nail_normal.png", RectScope(121, 110, 176, 176),
      "assets/answers/nail.png", Color(0xff87a09e), Color(0xffd6d6d6)),
//  GameProfileBean(["shoe","flip flops"], "shoe", "assets/animations/shoe_normal.png", RectScope(129, 250, 176, 176),
//      "assets/answers/shoe.png", Color(0xffbf8858), Color(0xffd6d6d6)),
  GameProfileBean(["shovel"], "shovel", "assets/animations/shovel_normal.png", RectScope(82, 88, 255, 255),
      "assets/answers/shovel.png", Color(0xffffb208), Color(0xffd6d6d6)),
  GameProfileBean(["megaphone"], "megaphone", "assets/animations/megaphone_normal.png", RectScope(52, 53, 176, 176),
      "assets/answers/megaphone.png", Color(0xffff0000), Color(0xffd6d6d6)),
  GameProfileBean(["spider"], "spider", "assets/animations/spider_normal.png", RectScope(51, 146, 176, 176),
      "assets/answers/spider.png", Color(0xff6f3636), Color(0xffd6d6d6)),
  GameProfileBean(["suitcase"], "suitcase", "assets/animations/suitcase_normal.png", RectScope(53, 175, 255, 255),
      "assets/answers/suitcase.png", Color(0xffff0000), Color(0xffd6d6d6)),
]);
