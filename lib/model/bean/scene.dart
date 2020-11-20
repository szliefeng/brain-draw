import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class Scene {
  int level;

  int coin;

  String image;

  bool showFore;

  Scene({@required this.level, @required this.coin, @required this.image, this.showFore = true});

  factory Scene.def() => Scene(level: 0, coin: 0, image: R.assetsImagesScene0, showFore: false);
}
