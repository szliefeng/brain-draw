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

  ///这一关的友盟标识
  final String umentTag;

  GameProfileBean(this.answer, this.umentTag, this.animationEffect, this.rectScope, this.tipAnswer, this.drawColor,
      this.answerColor);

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
  GameProfileBean(["apple"], "苹果_牛顿", "assets/animations/apple.flr", RectScope(133, 24, 200, 200),
      "assets/answers/apple.png", Color(0xffFF0000), Colors.black),
  GameProfileBean(["sun"], "太阳_农夫", "assets/animations/sun.flr", RectScope(152, 19, 205, 205), "assets/answers/sun.png",
      Color(0xffFF7F00), Color(0xffD9D9D9)),
  GameProfileBean(["lightning"], "闪电_风筝", "assets/animations/lightning_normal.png", RectScope(53, 14, 255, 255),
      "assets/answers/lightning.png", Color(0xffFFB100), Color(0xffD9D9D9)),
  GameProfileBean(["birthday cake"], "生日蛋糕", "assets/animations/cake_normal.png", RectScope(53, 127, 255, 255),
      "assets/answers/cake.png", Color(0xff925717), Color(0xff00FF45)),
  GameProfileBean(["tooth", "square"], "牙齿_河马", "assets/animations/tooth_normal.png", RectScope(27, 97, 255, 255),
      "assets/answers/tooth.png", Color(0xffFFB100), Color(0xffD9D9D9)),
  GameProfileBean(["pillow", "square"], "枕头_肩膀酸痛", "assets/animations/pillow_normal.png", RectScope(108, 130, 255, 255),
      "assets/answers/pillow.png", Color(0xffFFB208), Color(0xffB9B9B9)),
  GameProfileBean(["banana"], "香蕉_猴子", "assets/animations/banana_normal.png", RectScope(96, 137, 255, 255),
      "assets/answers/banana.png", Color(0xffFFB208), Color(0xff727272)),
  GameProfileBean(["rain"], "下雨_枯萎的花", "assets/animations/rain_normal.png", RectScope(53, 14, 255, 255),
      "assets/answers/rain.png", Color(0xff0089FF), Color(0xffD9D9D9)),
  GameProfileBean(["cup"], "杯子_干杯", "assets/animations/cup_normal.png", RectScope(53, 71, 255, 255),
      "assets/answers/cup.png", Color(0xffFFB616), Color(0xff727272)),
  GameProfileBean(["wine glass"], "红酒杯_倒红酒", "assets/animations/wine_glass_normal.png", RectScope(86, 165, 255, 255),
      "assets/answers/wine_glass.png", Color(0xffFF2B73), Color(0xff727272)),
  GameProfileBean(["basketball"], "篮球", "assets/animations/basketball_normal.png", RectScope(53, 71, 255, 255),
      "assets/answers/basketball.png", Color(0xffD90000), Color(0xffD9D9D9)),
  GameProfileBean(["moon", "circle"], "月亮_狼", "assets/animations/moon_normal.png", RectScope(22, 44, 255, 255),
      "assets/answers/moon.png", Color(0xffFFD800), Color(0xff727272)),
  GameProfileBean(["television", "square"], "电视机", "assets/animations/television_normal.png",
      RectScope(20, 106, 255, 255), "assets/answers/television.png", Color(0xff000000), Color(0xff727272)),
  GameProfileBean(["wristwatch"], "手表", "assets/animations/wristwatch_normal.png", RectScope(104, 0, 255, 255),
      "assets/answers/wristwatch.png", Color(0xffFFD800), Color(0xffFF0000)),
  GameProfileBean(["scissors"], "剪刀_理发", "assets/animations/scissors_normal.png", RectScope(0, 0, 255, 255),
      "assets/answers/scissors.png", Color(0xffFF0000), Color(0xff000000)),
  GameProfileBean(["jail"], "监狱_狮子", "assets/animations/jail_normal.png", RectScope(82, 49, 255, 255),
      "assets/answers/jail.png", Color(0xff000000), Color(0xffFF0000)),
  GameProfileBean(["alarm clock"], "闹钟_迟到", "assets/animations/alarm_clock_normal.png", RectScope(108, 88, 255, 255),
      "assets/answers/alarm_clock.png", Color(0xffFF0000), Color(0xffd9d9d9)),
  GameProfileBean(["nose"], "鼻子", "assets/animations/nose_normal.png", RectScope(92, 127, 176, 176),
      "assets/answers/nose.png", Color(0xffFFB616), Color(0xffd6d6d6)),
  GameProfileBean(["tennis racquet"], "网球拍", "assets/animations/tennis_racquet_normal.png",
      RectScope(102, 20, 255, 255), "assets/answers/tennis_racquet.png", Color(0xff3F8DD6), Color(0xffd6d6d6)),
  GameProfileBean(["mouth", "banana", "boomerang", "canoe"], "嘴巴", "assets/animations/mouth_normal.png",
      RectScope(92, 127, 176, 176), "assets/answers/mouth.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["toothpaste"], "牙膏", "assets/animations/toothpaste_normal.png", RectScope(107, 46, 255, 255),
      "assets/answers/toothpaste.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["sock","shoe"], "袜子", "assets/animations/sock_normal.png", RectScope(47, 88, 255, 255),
      "assets/answers/sock.png", Color(0xffF2413E), Color(0xffd6d6d6)),
  GameProfileBean(["traffic light", "circle"], "红绿灯", "assets/animations/traffic_light_normal.png",
      RectScope(47, 5, 255, 255), "assets/answers/traffic_light.png", Color(0xffFBD42F), Color(0xffd6d6d6)),
  //7月1号添加
  GameProfileBean(["soccer ball"], "足球", "assets/animations/soccer_ball_normal.png", RectScope(126, 246, 176, 176),
      "assets/answers/soccer_ball.png", Color(0xff7B8890), Color(0xffd6d6d6)),
  GameProfileBean(["belt"], "皮带", "assets/animations/belt_normal.png", RectScope(104, 163, 176, 176),
      "assets/answers/belt.png", Color(0xffA55600), Color(0xffd6d6d6)),
  GameProfileBean(["matches"], "火柴", "assets/animations/matches_normal.png", RectScope(116, 107, 176, 176),
      "assets/answers/matches.png", Color(0xffFFB208), Color(0xffd6d6d6)),
  GameProfileBean(["skull"], "头骨", "assets/animations/skull_normal.png", RectScope(184, 27, 176, 176),
      "assets/answers/skull.png", Color(0xffFFB208), Color(0xffd6d6d6)),
  GameProfileBean(["snowman"], "雪人", "assets/animations/snowman_normal.png", RectScope(11, 75, 255, 255),
      "assets/answers/snowman.png", Color(0xffd6f1ff), Color(0xffd6d6d6)),
  GameProfileBean(["spoon"], "勺子", "assets/animations/spoon_normal.png", RectScope(59, 143, 176, 176),
      "assets/answers/spoon.png", Color(0xffffb208), Color(0xffd6d6d6)),
  GameProfileBean(["ladder"], "梯子", "assets/animations/ladder_normal.png", RectScope(105, 126, 255, 255),
      "assets/answers/ladder.png", Color(0xffcc9c62), Color(0xffd6d6d6)),
  GameProfileBean(["stethoscope"], "听诊器", "assets/animations/stethoscope_normal.png", RectScope(105, 22, 255, 255),
      "assets/answers/stethoscope.png", Color(0xff9b9b9b), Color(0xffd6d6d6)),
  GameProfileBean(["toe"], "脚趾头", "assets/animations/toe_normal.png", RectScope(47, 238, 176, 176),
      "assets/answers/toe.png", Color(0xffffe2c0), Color(0xffd6d6d6)),
  GameProfileBean(["tornado"], "龙卷风", "assets/animations/tornado_normal.png", RectScope(105, 37, 255, 255),
      "assets/answers/tornado.png", Color(0xffffb208), Color(0xffd6d6d6)),
  GameProfileBean(["vase"], "花瓶", "assets/animations/vase_normal.png", RectScope(53, 37, 255, 255),
      "assets/answers/vase.png", Color(0xfff8ff99), Color(0xffd6d6d6)),
  GameProfileBean(["washing machine"], "洗衣机", "assets/animations/washing_machine_normal.png",
      RectScope(18, 76, 255, 255), "assets/answers/washing_machine.png", Color(0xffeaf2e3), Color(0xffd6d6d6)),
  GameProfileBean(["sword"], "剑", "assets/animations/sword_normal.png", RectScope(137, 60, 176, 176),
      "assets/answers/sword.png", Color(0xffd8f3f3), Color(0xffd6d6d6)),
  GameProfileBean(["wheel"], "车轮", "assets/animations/wheel_normal.png", RectScope(22, 215, 176, 176),
      "assets/answers/wheel.png", Color(0xff908485), Color(0xffd6d6d6)),
]);
