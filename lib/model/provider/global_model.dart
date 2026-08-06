import 'package:bestBrain/model/logic/global_logic.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:flutter/material.dart';

class GlobalModel with ChangeNotifier {
  BuildContext? context;

late   GlobalLogic logic;

late   Locale? currentLocale;

  ///是否开启卡通人物说话
  bool _isNotQuietCartoon = true;

late   bool petComplete;

  /// 第一次打开app的时间
  int firstOpenTime = -1;

  bool get isNotQuietCartoon {
    //宠物没有完全体的时候， 始终为关闭卡通形象的状态
    if (petComplete != true) return false;
    return _isNotQuietCartoon;
  }

  set isNotQuietCartoon(bool b) {
    this._isNotQuietCartoon = b;
    logic.changeQuietCartoon(b);
    notifyListeners();
  }

  ///是否从游戏界面到商店界面
  bool isGameToStore = false;

  ///当前正在玩的游戏模式
  int curPlayGameMode = normalMode;

  int interstitialLevelCount = 0;

  GlobalModel() {
    logic = GlobalLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;

      await logic.getFirstOpenTime();
      await logic.getLanguage();

      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
