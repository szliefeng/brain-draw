import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

class PetDecoration {
  int level;
  int coin;

  int hatIndex;
  int glassesIndex;
  int clothesIndex;

  PetDecoration({@required this.level, @required this.coin, @required this.hatIndex,@required this.glassesIndex, @required this.clothesIndex});

  factory PetDecoration.def() => PetDecoration(level: 0, coin: 0, hatIndex: 1, glassesIndex: 1, clothesIndex: 1);
}
