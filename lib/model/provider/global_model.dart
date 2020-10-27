import 'package:bestBrain/model/logic/global_logic.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GlobalModel with ChangeNotifier {
  BuildContext context;

  GlobalLogic logic;

  PetModel petModel;

  Locale currentLocale;

  bool _isShowCartoon = true;

  bool get isShowCartoon {
    if (petModel?.isComplete != true) return false;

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

      await logic.getLanguage();

      refresh();
    }
  }

  void setPetModel(PetModel petModel) {
    this.petModel = petModel;
  }

  void refresh() {
    notifyListeners();
  }
}
