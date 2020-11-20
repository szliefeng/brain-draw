import 'dart:async';

import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';

class HomePetLogic {
  HomePetModel _model;

  Timer _tipTimer;

  HomePetLogic(this._model);

  void onSceneUpgrade() async {
    if (_model.isUpgrade) return;

    _model.homeModel.logic.playWave();
    var result = await _model.homeSceneModel.logic.onUpgrade();
    if (result == false) {
      //金币不足
      _showUpgradeTip(PetSceneUpgradeTip.noCoin);
    } else if (result == true) {
      //升级成功
      umengEvent(name: "pet_scene_upgrade_success", label: "${_model.homeSceneModel.scene.level}");
      _model.isUpgrade = true;
      _model.refresh();
    }
  }

  void onSceneMax() {
    _showUpgradeTip(PetSceneUpgradeTip.fullLevel);
  }

  void onPetEdit() {
    _model.homeModel.logic.onEnterPetEdit();
  }

  void _showUpgradeTip(PetSceneUpgradeTip tip) {
    if (!_model.showUpgradeTip) {
      _model.showUpgradeTip = true;
      _model.petSceneUpgradeTip = tip;
      _model.refresh();
    }

    _delayCancelTip();
  }

  void reverseUpgradeTip(){
    _model.upgradeTipController?.reverse();
  }

  void hideUpgradeTip() {
    _model.showUpgradeTip = false;
    _model.refresh();
  }

  void _delayCancelTip() {
    _tipTimer?.cancel();
    _tipTimer = Timer(const Duration(seconds: 3), () {
      _model.upgradeTipController?.reverse();
    });
  }

  void upgradeFinish() {
    if(!_model.isUpgrade) return;

    _model.isUpgrade = false;
    _model.refresh();
  }

  void dispose() {
    _tipTimer?.cancel();
  }
}
