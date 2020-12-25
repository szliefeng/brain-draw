import 'dart:async';

import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/dialog/egg_broken_dialog/egg_broken_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/pet_decoration.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class PetLogic {
  PetModel _model;

  List<PetDecoration> _decorationList;

  PetLogic(this._model);

  void getPetDecorationList() {
    _decorationList = [
      PetDecoration.def(),
      PetDecoration(level: 1, coin: 10, hatIndex: 2, glassesIndex: 2, clothesIndex: 2),
      PetDecoration(level: 2, coin: 30, hatIndex: 3, glassesIndex: 3, clothesIndex: 3),
      PetDecoration(level: 3, coin: 50, hatIndex: 4, glassesIndex: 4, clothesIndex: 4),
      PetDecoration(level: 4, coin: 70, hatIndex: 5, glassesIndex: 5, clothesIndex: 5),
      PetDecoration(level: 5, coin: 90, hatIndex: 6, glassesIndex: 6, clothesIndex: 6),
      PetDecoration(level: 6, coin: 110, hatIndex: 7, glassesIndex: 7, clothesIndex: 7),
      PetDecoration(level: 7, coin: 130, hatIndex: 8, glassesIndex: 8, clothesIndex: 8),
      PetDecoration(level: 8, coin: 150, hatIndex: 9, glassesIndex: 9, clothesIndex: 9),
      PetDecoration(level: 9, coin: 170, hatIndex: 10, glassesIndex: 10, clothesIndex: 10),
      PetDecoration(level: 10, coin: 190, hatIndex: 11, glassesIndex: 11, clothesIndex: 11),
      PetDecoration(level: 11, coin: 210, hatIndex: 12, glassesIndex: 12, clothesIndex: 12),
      PetDecoration(level: 12, coin: 230, hatIndex: 13, glassesIndex: 13, clothesIndex: 13),
    ];
  }

  void initSpeaks() {
    _model.speaks?.clear();
    _model.speaks = [
      S.of(_model.context).petSpeak2,
      S.of(_model.context).petSpeak3,
      S.of(_model.context).petSpeak4,
      S.of(_model.context).petSpeak5,
    ];
    if (!_model.isDecorationMax) {
      _model.speaks.add(S.of(_model.context).petSpeak1);
    }
  }

  void changeSpeak() {
    initSpeaks();
    if (_model.speakSentence % _model.speaks.length == 0) {
      _model.speaks.shuffle();
    }
    _model.speakSentence++;
    _model.speak = _model.speaks[_model.speakSentence % _model.speaks.length];
    _model.refresh();
  }

  void setSpeak(String speak) {
    _model.speak = speak;
    _model.refresh();
  }

  Future getLevel() async {
    var sp = await SpUtil.instance;
    var customPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    _model.level = sp.getInt(SharedPreferencesKeys.petLevel) ?? 0;

    if (_model.level == 0 && customPass > 0) {
      //从宠物之前的版本更新到这版时，设置宠物等级
      _model.level = customPass;
      _saveLevel();
    }

    _model.isComplete = _model.level >= petCompleteLevel;
    _model.globalModel.logic.updatePetComplete(_model.isComplete);

    await _setPetBroken();
  }

  Future<bool> _setPetBroken() async{
    var spUtil = await SpUtil.instance;
    if (_model.isComplete == true && spUtil.getBool(SharedPreferencesKeys.showPetBroken) != true) {
      spUtil.putBool(SharedPreferencesKeys.showPetBroken, true);
    }
  }

  Future getDecorationLevel() async {
    var sp = await SpUtil.instance;
    _model.decorationLevel = sp.getInt(SharedPreferencesKeys.petDecorationLevel) ?? 0;
    debugPrint('petDecorationLevel --> ${_model.decorationLevel}');

    if (_model.decorationLevel >= _decorationList.length - 1) {
      //最大等级
      _model.decorationLevel = _decorationList.length - 1;
      _saveDecorationLevel();
    }
  }

  void getDecoration() {
    _model.decoration = _decorationList[_model.decorationLevel];
  }

  void getNextUpgradeDecoration() {
    if (_model.decorationLevel >= _decorationList.length - 1) {
      _model.isDecorationMax = true;
      _model.nextUpgradeDecoration = null;
      return;
    }

    _model.nextUpgradeDecoration = _decorationList[_model.decorationLevel + 1];
  }

  Future<bool> onUpgradeDecoration({VoidCallback onSuccess, VoidCallback onNoCoin}) async {
    if (_model.isDecorationMax) return null;

    if (_model.playerModel.logic.useCoin(_model.nextUpgradeDecoration.coin, method: '宠物装扮升级')) {
      //升级成功
      _model.decorationLevel++;
      getDecoration();
      getNextUpgradeDecoration();
      _model.refresh();

      _saveDecorationLevel();
      onSuccess?.call();
      return true;
    } else {
      //金币不足
      var isShow = await Provider.of<PetUpgradeNoCoinModel>(_model.context, listen: false).showNoCoinDialog(_model.context);
      if(!isShow) {
        onNoCoin?.call();
      }
      return false;
    }
  }

  ///返回 true 表示显示通知， 返回false表示未显示
  Future<bool> updateLevel(int passLevel) async {
    if (passLevel <= _model.level) return false;

    _model.level = passLevel;
    _model.refresh();

    _saveLevel();

    // bool isShowNotification = false;
    //
    // if (_model.level == petLevelSplit) {
    //   NotificationConfig.instance.showEggSplit(_model.context);
    //   isShowNotification = true;
    // }

    //完全体
    if (_model.level >= petCompleteLevel && !_model.isComplete) {
      umengEvent(name: 'pet_upgrade_complete', map: {'petLevel': '${_model.level}'});
      // isShowNotification = true;

      _model.isComplete = true;
      _model.refresh();

      // NotificationConfig.instance.showPetBrokenNotification(_model.context);

      _model.globalModel.logic.updatePetComplete(_model.isComplete);
    }

    // return isShowNotification;
    return false;
  }

  Future _saveLevel() async {
    var sp = await SpUtil.instance;
    return sp.putInt(SharedPreferencesKeys.petLevel, _model.level);
  }

  Future _saveDecorationLevel() async {
    debugPrint('_saveDecorationLevel --> ${_model.decorationLevel}');

    var sp = await SpUtil.instance;
    return sp.putInt(SharedPreferencesKeys.petDecorationLevel, _model.decorationLevel);
  }
}
