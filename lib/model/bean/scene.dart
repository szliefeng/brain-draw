class Scene {
  int level;

  int coin;

  Scene(this.level, this.coin);

  factory Scene.def() => Scene(0, 0);
}
