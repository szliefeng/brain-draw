import 'package:bestBrain/model/logic/global_logic.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GlobalModel with ChangeNotifier {
  BuildContext context;

  GlobalLogic logic;

  Locale currentLocale;

  int tipCount;

  bool _isVibration = false;

  bool get isVibration => _isVibration;

  set isVibration(bool b) {
    this._isVibration = b;
    logic.changeVibration(b);
    notifyListeners();
  }

  bool _isPlayMusic = true;

  bool get isPlayMusic => _isPlayMusic;

  set isPlayMusic(bool b) {
    this._isPlayMusic = b;
    logic.changePlayMusic(b);
    notifyListeners();
  }

  bool _isShowCartoon = true;

  bool get isShowCartoon {
    int config = Provider.of<RemoteConfigModel>(context, listen: false).showCartoon2;
    if (config == 0) {
      _isShowCartoon = true;
    } else if (config == 1) {
      _isShowCartoon = false;
    }
    debugPrint("isShowCartoon --> $_isShowCartoon");
    return _isShowCartoon;
  }

  set isShowCartoon(bool b) {
    this._isShowCartoon = b;
    logic.changeShowCartoon(b);
    notifyListeners();
  }

  ///是否从游戏界面到商店界面
  bool isGameToStore = false;

  GlobalModel() {
    logic = GlobalLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      await SpUtil.getInstance();
      await logic.getLanguage();
      await logic.getIsPlayMusic();
      await logic.getIsVibration();
      await logic.initTipCount();
      refresh();
    }
  }

  void refresh() {
    notifyListeners();
  }
}
