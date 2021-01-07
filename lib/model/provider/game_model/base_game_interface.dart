import 'package:flutter/cupertino.dart';

abstract class BaseGameInterface {
  ///初始化
  void initContext(BuildContext context);

  ///开始游戏
  void startGame(int level);

  ///加载游戏资源
  void loadGameResources();

  ///结束游戏
  void endGame();

  ///重新开始游戏
  void restartGame();

  ///下一关
  void nextLevel();
}