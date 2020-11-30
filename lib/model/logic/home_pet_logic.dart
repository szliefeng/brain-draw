import 'dart:async';

import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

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
      var isShow = await Provider.of<PetUpgradeNoCoinModel>(_model.context, listen: false).showNoCoinDialog(_model.context);
      if(!isShow) {
        _showUpgradeTip(PetSceneUpgradeTip.noCoin);
      }
    } else if (result == true) {
      //升级成功
      umengEvent(name: "pet_scene_upgrade_success", label: "${_model.homeSceneModel.scene.level}");
      _model.isUpgrade = true;
      _model.refresh();
    }
  }

  void onNoComplete() {
    _showUpgradeTip(PetSceneUpgradeTip.noComplete);
  }

  void onSceneMax() {
    _showUpgradeTip(PetSceneUpgradeTip.fullLevel);
  }

  Future showPetGuide() async {
    if(_model.petModel.isComplete != true) return;

    var spUtil = await SpUtil.instance;
    if (!(spUtil.getBool(SharedPreferencesKeys.showUpgradeGuide) ?? false)) {
      spUtil.putBool(SharedPreferencesKeys.showUpgradeGuide, true);
      _showUpgradeTip(PetSceneUpgradeTip.upgradeGuide, isGuide: true);
    } else if (!(spUtil.getBool(SharedPreferencesKeys.showClothesGuide) ?? false)) {
      _showClothesTip();
    }
  }

  void onPetEdit() {
    _model.homeModel.logic.onEnterPetEdit();
    upgradeFinish();
    reverseTip();
  }

  void _showUpgradeTip(PetSceneUpgradeTip tip, {bool isGuide = false}) {
    if(_model.showUpgradeTip || _model.showClothesTip || _model.showSpeak) return;

    if (!_model.showUpgradeTip) {
      _model.showUpgradeTip = true;
      _model.petSceneUpgradeTip = tip;
      _model.refresh();
    }
    if (isGuide) {
      _delayCancelTip(status: 1, time: 5, onDismiss: (){
        _showClothesTip();
      });
    } else {
      _delayCancelTip(status: 1);
    }
  }

  void _showClothesTip() async {
    var spUtil = await SpUtil.instance;
    spUtil.putBool(SharedPreferencesKeys.showClothesGuide, true);

    umengEvent(name: 'show_pet_guide');

    if (!_model.showClothesTip) {
      _model.showClothesTip = true;
      _model.refresh();
    }

    _delayCancelTip(status: 2, time: 5);
  }

  void showSpeak() {
    if(_model.showUpgradeTip || _model.showClothesTip) return;

    if (!_model.showSpeak) {
      umengEvent(name: "click_pet_speak", label: 'pet_page');
      _model.showSpeak = true;
      _model.refresh();
      Provider.of<PetModel>(_model.context,listen: false).logic.changeSpeak();
    }

    _delayCancelTip(status: 3);
  }

  void reverseTip() {
    _model.upgradeTipController?.reverse();
    _model.clothesTipController?.reverse();
    _model.speakController?.reverse();
  }

  void hideUpgradeTip() {
    _model.showUpgradeTip = false;
    _model.refresh();
  }

  void hideClothesTip() {
    _model.showClothesTip = false;
    _model.refresh();
  }

  void hideSpeak(){
    _model.showSpeak = false;
    _model.refresh();
  }

  void _delayCancelTip({int status, int time = 3, VoidCallback onDismiss}) {
    _tipTimer?.cancel();
    _tipTimer = Timer(Duration(seconds: time), () {
      if (status == 1) {
        _model.upgradeTipController?.reverse();
      } else if (status == 2) {
        _model.clothesTipController?.reverse();
      } else if (status == 3) {
        _model.speakController?.reverse();
      }
      onDismiss?.call();
    });
  }

  void upgradeFinish() {
    if (!_model.isUpgrade) return;

    _model.isUpgrade = false;
    _model.refresh();
  }

  void dispose() {
    _tipTimer?.cancel();
  }
}
