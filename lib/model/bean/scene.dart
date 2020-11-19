import 'package:bestBrain/r.dart';

class Scene {
  int level;

  int coin;

  String image;

  Scene(this.level, this.coin, this.image);

  factory Scene.def() => Scene(0, 0, R.assetsImagesScene0);
}
