import 'dart:async';

import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/dialog/coins_not_enough_dialog.dart';
import 'package:bestBrain/dialog/egg_broken_dialog/egg_broken_dialog.dart';
import 'package:bestBrain/dialog/pet_not_upgrade_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class PetLogic {
  PetModel _model;

  PetLogic(this._model);

  void getPetDecorationStyleList() {
    //id不重复，id和素材对应
    _model.list = [
      PetDecorationStyle.clothes(decorationList: [
        PetDecoration.def(id: 5000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 5001, icon: R.assetsImagesIcPetClothes1, animIndex: 2, coin: 100),
        PetDecoration.coin(id: 5002, icon: R.assetsImagesIcPetClothes2, animIndex: 3, coin: 100),
        PetDecoration.coin(id: 5003, icon: R.assetsImagesIcPetClothes3, animIndex: 4, coin: 150),
        PetDecoration.coin(id: 5004, icon: R.assetsImagesIcPetClothes4, animIndex: 5, coin: 200),
      ]),
      PetDecorationStyle.glasses(decorationList: [
        PetDecoration.def(id: 6000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 6001, icon: R.assetsImagesIcPetGlasses1, animIndex: 2, coin: 100),
        PetDecoration.coin(id: 6002, icon: R.assetsImagesIcPetGlasses2, animIndex: 3, coin: 100),
        PetDecoration.coin(id: 6003, icon: R.assetsImagesIcPetGlasses3, animIndex: 4, coin: 150),
        PetDecoration.coin(id: 6004, icon: R.assetsImagesIcPetGlasses4, animIndex: 5, coin: 200),
      ]),
      PetDecorationStyle.hat(decorationList: [
        PetDecoration.def(id: 4000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 4001, icon: R.assetsImagesIcPetHat1, animIndex: 2, coin: 100),
        PetDecoration.coin(id: 4002, icon: R.assetsImagesIcPetHat2, animIndex: 3, coin: 100),
        PetDecoration.coin(id: 4003, icon: R.assetsImagesIcPetHat3, animIndex: 4, coin: 150),
        PetDecoration.coin(id: 4004, icon: R.assetsImagesIcPetHat4, animIndex: 5, coin: 200),
        PetDecoration.coin(id: 4005, icon: R.assetsImagesIcPetHat5, animIndex: 6, coin: 200),
        PetDecoration.coin(id: 4006, icon: R.assetsImagesIcPetHat6, animIndex: 7, coin: 200),
        PetDecoration.coin(id: 4007, icon: R.assetsImagesIcPetHat7, animIndex: 8, coin: 200),
        PetDecoration.coin(id: 4008, icon: R.assetsImagesIcPetHat8, animIndex: 9, coin: 200),
        PetDecoration.coin(id: 4009, icon: R.assetsImagesIcPetHat9, animIndex: 10, coin: 200),
        PetDecoration.coin(id: 4010, icon: R.assetsImagesIcPetHat10, animIndex: 11, coin: 200),
      ]),
    ];
  }

  void initSpeaks(){
    _model.speaks?.clear();
    _model.speaks = [
      S.of(_model.context).petSpeak1,
      S.of(_model.context).petSpeak2,
      S.of(_model.context).petSpeak3,
      S.of(_model.context).petSpeak4,
      S.of(_model.context).petSpeak5,
    ];
  }

  void changeSpeak(){
    initSpeaks();
    if(_model.speakSentence % _model.speaks.length == 0){
      _model.speaks.shuffle();
    }
    _model.speakSentence ++;
    _model.refresh();
  }

  void initSelectDecorationMap() {
    _model.selectDecorationMap = {};
    _model.list.forEach((style) => _model.selectDecorationMap.putIfAbsent(style.id, () => style.defDecoration));
  }

  void initUnlockIdMap() {
    _model.unlockIdMap = {};
    _model.list.forEach((style) => _model.unlockIdMap.putIfAbsent(style.id, () => []));
  }

  Future getData() async {
    var sp = await SpUtil.instance;

    _model.list.forEach((style) {
      _model.unlockIdMap[style.id] = sp.getStringList('unlock_${style.id}')?.map((e) => int.tryParse(e) ?? -1)?.toList() ?? [];
      _model.selectDecorationMap[style.id] = style.getPetDecoration(sp.getInt('select_${style.id}') ?? -1);

      if (!_verifyValid(style.id)) _model.selectDecorationMap[style.id] = style.defDecoration;
    });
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
  }

  void onUse(PetDecorationStyle style, PetDecoration decoration) async {
    FeedbackUtil.click();

    if (!_model.isComplete) {
      showPetNotUpgradeDialog(_model.context);
      return;
    }

    umengEvent(name: 'pet_decoration_use', map: {'styleId': style.id, 'decorationId': '${decoration.id}', 'composeId': '${style.id}_${decoration.id}'});

    _model.selectDecorationMap[style.id] = decoration;
    if (!_verifyValid(style.id)) _model.selectDecorationMap[style.id] = style.defDecoration;
    _model.refresh();

    _saveSelectId(style.id);
  }

  void onBuy(PetDecorationStyle style, PetDecoration decoration) async {
    FeedbackUtil.click();

    if (!_model.isComplete) {
      showPetNotUpgradeDialog(_model.context);
      return;
    }

    if (_model.playerModel.logic.useCoin(decoration.coin)) {
      umengEvent(name: 'pet_decoration_buy', map: {'styleId': style.id, 'decorationId': '${decoration.id}', 'composeId': '${style.id}_${decoration.id}'});
      _unlockUse(style.id, decoration);
    } else {
      var isShow = await Provider.of<PetUpgradeNoCoinModel>(_model.context, listen: false).showNoCoinDialog(_model.context);
      if(!isShow) {
        showCoinsNotEnoughDialog(_model.context);
      }
    }
  }

  void onAd(PetDecorationStyle style, PetDecoration decoration) async {
    FeedbackUtil.click();

    if (!_model.isComplete) {
      showPetNotUpgradeDialog(_model.context);
      return;
    }

    var result = await showRewarded(_model.context, gameMode: petRewarded);
    if (!result) return;

    _unlockUse(style.id, decoration);
  }

  ///返回 true 表示显示通知， 返回false表示未显示
  Future<bool> updateLevel(int passLevel) async {
    if (passLevel <= _model.level) return false;

    _model.level = passLevel;
    _model.refresh();

    _saveLevel();

    bool isShowNotification = false;

    if (_model.level == petLevelSplit) {
      NotificationConfig.instance.showEggSplit(_model.context);
      isShowNotification = true;
    }

    //完全体
    if (_model.level >= petCompleteLevel && !_model.isComplete) {
      umengEvent(name: 'pet_upgrade_complete', map: {'petLevel': '${_model.level}'});
      isShowNotification = true;

      _model.isComplete = true;
      _model.refresh();

      await showEggBrokenDialog(_model.context);

      _model.globalModel.logic.updatePetComplete(_model.isComplete);
    }

    return isShowNotification;
  }

  //解锁并使用
  void _unlockUse(String styleId, PetDecoration decoration) {
    if (!_model.unlockIdMap.containsKey(decoration.id)) _model.unlockIdMap[styleId].add(decoration.id);
    _model.selectDecorationMap[styleId] = decoration;
    _model.refresh();

    _saveUnlockIdList(styleId);
    _saveSelectId(styleId);
  }

  //验证当前使用的是否合法
  bool _verifyValid(String styleId) {
    return _model.unlockIdMap[styleId].contains(_model.selectDecorationMap[styleId].id) || _model.selectDecorationMap[styleId].id == -1;
  }

  Future _saveSelectId(String styleId) async {
    var sp = await SpUtil.instance;
    return sp.putInt('select_$styleId', _model.selectDecorationMap[styleId].id);
  }

  Future _saveUnlockIdList(String styleId) async {
    var sp = await SpUtil.instance;
    return sp.putStringList('unlock_$styleId', _model.unlockIdMap[styleId].map((e) => '$e').toList());
  }

  Future _saveLevel() async {
    var sp = await SpUtil.instance;
    return sp.putInt(SharedPreferencesKeys.petLevel, _model.level);
  }
}
