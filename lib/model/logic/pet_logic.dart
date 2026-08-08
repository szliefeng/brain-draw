import 'dart:async';
import 'dart:math';

import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/bean/pet_decoration.dart';
import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';

typedef UpgradeClothesTip = void Function(int level);

class PetLogic {
  PetModel _model;

late   List<PetDecoration> _decorationList;

late   Timer _clothesUpgradeEffectTimer;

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

  // 装扮等级 关卡等级的映射关系
  void getDecorationLevelMap() {
    var step = (gameNormalList.length - petCompleteLevel) / _decorationList.length;

    Map<int, int> map = {};
    for (int i = petCompleteLevel; i < gameNormalList.length; i++) {
      var level = (i - petCompleteLevel) ~/ step;

      if (level > _decorationList.last.level) {
        level = _decorationList.last.level;
      }

      if (!map.containsKey(level)) map.putIfAbsent(level, () => i);
    }

    _model.decorationLevelMap = map;

    debugPrint('装扮等级 关卡等级的映射关系:  ${_model.decorationLevelMap}');
  }

  void initSpeaks() {
    _model.speaks?.clear();
    _model.speaks = [
      S.of(_model.context!).petSpeak2,
      S.of(_model.context!).petSpeak3,
      S.of(_model.context!).petSpeak4,
      S.of(_model.context!).petSpeak5,
    ];
  }

  Future changeSpeak() async {
    var sp = await SpUtil.instance;
    var level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    var sceneLevel = sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
    var scene = level2SceneLevel(level);

    initSpeaks();
    if (sceneLevel < scene && level > 16) {
      if (!_model.isShowPetLeaving) {
        _model.speak = [RichTextData(S.of(_model.context!).pet_leaving_comeback(scene))];
        _model.refresh();
        _model.isShowPetLeaving = true;
        return;
      }
      _model.speaks.add(S.of(_model.context!).pet_leaving_comeback(scene));
    }
    if (_model.speakSentence % _model.speaks.length == 0) {
      _model.speaks.shuffle();
    }
    _model.speakSentence++;
    var text = _model.speaks[_model.speakSentence % _model.speaks.length];
    _model.speak = [RichTextData(text)];
    _model.refresh();
  }

  void setSpeak(List<RichTextData> speak) {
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
    _model.globalModel.logic.updatePetComplete(_model.isComplete == true);

    await _setPetBroken();
  }

  Future<void> _setPetBroken() async {
    var spUtil = await SpUtil.instance;
    if (_model.isComplete == true && spUtil.getBool(SharedPreferencesKeys.showPetBroken) != true) {
      spUtil.putBool(SharedPreferencesKeys.showPetBroken, true);
    }
  }

  Future getDecorationLevel() async {
    var sp = await SpUtil.instance;
    var petDecorationLevel = sp.getInt(SharedPreferencesKeys.petDecorationLevel) ?? 0;

    var level = petLevel2DecorationLevel();

    _model.decorationLevel = max(petDecorationLevel, level);

    // 超出 使用最大等级
    if (_model.decorationLevel > _decorationList.last.level) {
      _model.decorationLevel = _decorationList.last.level;
      _saveDecorationLevel();
    }
  }

  // 宠物等级 -> 装扮等级
  int petLevel2DecorationLevel({int? petLevel}) {
    petLevel ??= _model.level;

    int decorationLevel = 0;
    _model.decorationLevelMap.forEach((_decorationLevel, _petLevel) {
      if (petLevel! >= _petLevel) {
        decorationLevel = _decorationLevel;
        return;
      }
    });
    return decorationLevel;
  }

  // 装扮等级 -> 宠物等级
  int decorationLevel2PetLevel(int decorationLevel) {
    if (_model.decorationLevelMap.containsKey(decorationLevel)) {
      return _model.decorationLevelMap[decorationLevel] ?? -1;
    } else {
      return -1;
    }
  }

  void getDecoration() {
    if (_model.decorationLevel >= _decorationList.last.level) {
      _model.isDecorationMax = true;
      _model.decorationLevel = _decorationList.last.level;
    }

    _model.decoration = _decorationList[_model.decorationLevel];
  }

  ///返回 true 表示显示通知， 返回false表示未显示
  Future<bool> updateLevel(int passLevel, {bool petLeaving = false}) async {
    if (passLevel <= _model.level) return false;

    _model.level = passLevel;
    _checkClothesUpgrade(petLeaving);
    _model.refresh();

    _saveLevel();

    bool isShowNotification = false;

    if (_model.level == petLevelSplit) {
      NotificationConfig.instance.showEggSplit(_model.context!);
      isShowNotification = true;
    }

    //完全体
    if (_model.level >= petCompleteLevel && _model.isComplete != true) {
      umengEvent(name: 'pet_upgrade_complete', map: {'petLevel': '${_model.level}'});
      isShowNotification = true;

      _model.isComplete = true;
      _model.refresh();

      NotificationConfig.instance.showPetBrokenNotification(_model.context!);

      _model.globalModel.logic.updatePetComplete(_model.isComplete == true);
    }

    return isShowNotification;
  }

  void _checkClothesUpgrade(bool petLeaving) {
    var level = petLevel2DecorationLevel();

    if (level <= _model.decorationLevel) return;

    // 装扮升级

    if (level > _decorationList.last.level) {
      level = _decorationList.last.level;
    }

    _model.upgradeClothesLevel = level;
    if (!petLeaving) {
      _model.isShowClothesUpgradeEffect = true;
    }

    _clothesUpgradeEffectTimer = Timer(const Duration(milliseconds: 500), () {
      _model.decorationLevel = _model.upgradeClothesLevel;

      getDecoration();
      _model.refresh();

      _saveDecorationLevel();
    });
  }

  void clothesUpgradeEffectComplete() {
    _model.isShowClothesUpgradeEffect = false;
    _model.refresh();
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

  ///关卡数对应场景等级关系
  int level2SceneLevel(int level) {
    var list1 = [16, 26, 36, 46, 56, 66, 76, 86, 96, 106, 116, 126, 136];
    var list2 = [3, 4, 5, 6, 7, 7, 8, 8, 9, 9, 10, 10, 11];
    var sceneLevel = 0;

    for (var i = 0; i < list1.length; i++) {
      if (level == list1[i]) {
        sceneLevel = list2[i];
      }
      if (level < list1[i]) {
        if (i == 0) {
          sceneLevel = 3;
        } else {
          sceneLevel = list2[i - 1];
          break;
        }
      }
    }
    return sceneLevel;
  }

  void dispose() {
    _clothesUpgradeEffectTimer?.cancel();
  }
}
