import 'dart:async';

import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:oktoast/oktoast.dart';

class HomePetLogic {
  HomePetModel _model;

  Timer _tipTimer;

  HomePetLogic(this._model);

  void onSceneUpgrade() async {
    if(_model.isUpgrade) return;

    _model.homeModel.logic.playWave();
    var result = await _model.homeSceneModel.logic.onUpgrade();
    if (result == false) {
      //金币不足
      _showUpgradeNoCoinTip();
    } else if (result == true) {
      //升级成功
      _model.isUpgrade = true;
      _model.refresh();
      showToast('升级成功');
    }
  }

  void onSceneMax() {}

  void onPetEdit() {
    _model.homeModel.logic.onEnterPetEdit();
  }

  void _showUpgradeNoCoinTip() {
    if (!_model.showUpgradeNoCoinTip) {
      _model.showUpgradeNoCoinTip = true;
      _model.refresh();
    }

    _delayCancelTip();
  }

  void reverseUpgradeNoCoinTip(){
    _model.upgradeNoCoinTipController?.reverse();
  }

  void hideUpgradeNoCoinTip() {
    _model.showUpgradeNoCoinTip = false;
    _model.refresh();
  }

  void _delayCancelTip() {
    _tipTimer?.cancel();
    _tipTimer = Timer(const Duration(seconds: 3), () {
      _model.upgradeNoCoinTipController?.reverse();
    });
  }

  void upgradeFinish(){
    _model.isUpgrade = false;
    _model.refresh();
  }

  void dispose() {
    _tipTimer?.cancel();
  }
}
