import 'dart:async';

import 'package:bestBrain/dialog/egg_broken_dialog/egg_broken_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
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

  Future showPetGuide() async {
    if(_model.petModel.isComplete != true) return;

    if(await _isShowPetBroken()) return;

    debugPrint('showPetGuide');
    upgradeFinish();
    reverseTip();

    var spUtil = await SpUtil.instance;
    if (!(spUtil.getBool(SharedPreferencesKeys.showUpgradeGuide) ?? false)) {
      await spUtil.putBool(SharedPreferencesKeys.showUpgradeGuide, true);
      _showUpgradeTip(PetUpgradeTip.guide, isGuide: true);
    } else if (!(spUtil.getBool(SharedPreferencesKeys.showClothesGuide) ?? false)) {
      await _showClothesTip(PetUpgradeTip.guide, isGuide: true);
    }

    showSpeak(isGuide: true);
  }

  Future<bool> _isShowPetBroken() async{
    var spUtil = await SpUtil.instance;
    var showPetBroken = spUtil.getBool(SharedPreferencesKeys.showPetBroken) ?? false;
    if (showPetBroken || !_model.petModel.isComplete) {
      return false;
    }
    return true;
  }

  Future<bool> showPetBroken() async{
    var isShow = await _isShowPetBroken();
    if (isShow) {
      _model.homeModel.logic.onChangePage(PAGE_PET, isDoSomeThing: false);
      await showEggBrokenDialog(_model.context);
    }
    return isShow;
  }

  void onSceneUpgrade() async {
    if (_model.isUpgrade) return;

    _model.homeModel.logic.playWave();
    var result = await _model.homeSceneModel.logic.onUpgrade();
    if (result == false) {
      //金币不足
      var isShow = await Provider.of<PetUpgradeNoCoinModel>(_model.context, listen: false).showNoCoinDialog(_model.context);
      if(!isShow) {
        _showUpgradeTip(PetUpgradeTip.noCoin);
      }
    } else if (result == true) {
      //升级成功
      umengEvent(name: "pet_scene_upgrade_success", label: "${_model.homeSceneModel.scene.level}");
      _model.upgradeCoin = _model.homeSceneModel.scene.coin;
      _model.isUpgrade = true;
      _model.refresh();
    }
  }

  void onSceneNoComplete() {
    _showUpgradeTip(PetUpgradeTip.noComplete);
  }

  void onSceneMax() {
    _showUpgradeTip(PetUpgradeTip.fullLevel);
  }

  void onDecorationUpgrade() {
    if(_model.isUpgrade) return;
    _model.homeModel.logic.playWave();

    _model.petModel.logic.onUpgradeDecoration(onSuccess : () {
      umengEvent(name: "pet_clothes_upgrade_success", label: "${_model.petModel.decorationLevel}");
      _model.upgradeCoin = _model.petModel.decoration.coin;
      _model.isUpgrade = true;
      _model.refresh();
    }, onNoCoin: onClothesNoCoin);
  }

  void onClothesNoCoin() {
    _showClothesTip(PetUpgradeTip.noCoin);
  }

  void onClothesNoComplete() {
    _showClothesTip(PetUpgradeTip.noComplete);
  }

  void onClothesNoMax() {
    _showClothesTip(PetUpgradeTip.fullLevel);
  }

  void showSpeak({bool isGuide = false}) {
    if(_model.showUpgradeTip || _model.showClothesTip) return;

    if (!_model.showSpeak) {
      umengEvent(name: "click_pet_speak", label: 'pet_page');
      _model.showSpeak = true;
      _model.refresh();

      final coin = Provider.of<PlayerModel>(_model.context, listen: false).coin;
      final bool isMax = _model.homeSceneModel.isMax && _model.petModel.isDecorationMax;
      final int sceneCoin = _model.homeSceneModel.upgradeScene?.coin ?? 0;
      final int decorationCoin = _model.petModel.nextUpgradeDecoration?.coin ?? 0;
      final bool isCostCoin = (coin > sceneCoin || coin > decorationCoin);
      if (isGuide && !isMax && isCostCoin) {
        Provider.of<PetModel>(_model.context,listen: false).logic.setSpeak(S.of(_model.context).petSpeak1);
        _delayCancelTip(status: 3, time: 2);
      } else {
        Provider.of<PetModel>(_model.context,listen: false).logic.changeSpeak();
        _delayCancelTip(status: 3);
      }
    }
  }

  void _showUpgradeTip(PetUpgradeTip tip, {bool isGuide = false}) {
    if (_model.showUpgradeTip || _model.showClothesTip || _model.showSpeak) return;

    if (!_model.showUpgradeTip) {
      _model.showUpgradeTip = true;
      _model.petSceneUpgradeTip = tip;
      _model.refresh();
    }
    if (isGuide) {
      _delayCancelTip(status: 1, time: 5, onDismiss: (){
        _showClothesTip(PetUpgradeTip.guide, isGuide: true);
      });
    } else {
      _delayCancelTip(status: 1);
    }
  }

  Future _showClothesTip(PetUpgradeTip tip, {bool isGuide = false}) async {
    if (!isGuide && (_model.showUpgradeTip || _model.showClothesTip || _model.showSpeak)) return;

    if (!_model.showClothesTip) {
      _model.showClothesTip = true;
      _model.petDecorationTip = tip;
      _model.refresh();
    }

    if (isGuide) {
      var spUtil = await SpUtil.instance;
      spUtil.putBool(SharedPreferencesKeys.showClothesGuide, true);
      umengEvent(name: 'show_pet_guide');
      _delayCancelTip(status: 2, time: 5);
    } else {
      _delayCancelTip(status: 2);
    }
  }

  void reverseTip() {
    _model.showUpgradeTip = false;
    _model.showClothesTip = false;
    _model.showSpeak = false;
    _model.refresh();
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
