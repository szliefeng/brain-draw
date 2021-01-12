import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class Scene {
  int level;

  int coin;

  bool showFore;

  bool showFish;

  Scene({@required this.level, @required this.coin, this.showFore = true, this.showFish = false});

  factory Scene.def() => Scene(level: 0, coin: 0, showFore: false);
}
