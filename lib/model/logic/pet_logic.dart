import 'dart:async';

import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/dialog/coins_not_enough_dialog.dart';
import 'package:bestBrain/dialog/egg_broken_dialog/egg_broken_dialog.dart';
import 'package:bestBrain/dialog/pet_not_upgrade_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';

class PetLogic {
  PetModel _model;

  PetLogic(this._model);

  void getPetDecorationStyleList() {
    //id不重复，id和素材对应
    _model.list = [
      PetDecorationStyle.pot(decorationList: [
        PetDecoration.def(id: 1000, icon: R.assetsImagesIcPetDef, image: R.assetsImagesPetPotDef),
        PetDecoration.coin(id: 1001, icon: R.assetsImagesIcPetPot1, image: R.assetsImagesPetPot1, coin: 100),
        PetDecoration.coin(id: 1002, icon: R.assetsImagesIcPetPot2, image: R.assetsImagesPetPot2, coin: 100),
        PetDecoration.coin(id: 1003, icon: R.assetsImagesIcPetPot3, image: R.assetsImagesPetPot3, coin: 150),
        PetDecoration.coin(id: 1004, icon: R.assetsImagesIcPetPot4, image: R.assetsImagesPetPot4, coin: 200),
        PetDecoration.coin(id: 1005, icon: R.assetsImagesIcPetPot5, image: R.assetsImagesPetPot5, coin: 200),
      ]),
      // PetDecorationStyle.arm(decorationList: [
      //   PetDecoration.def(id: 2000, icon: R.assetsImagesIcPetDef, image: R.assetsImagesPetArmDef),
      //   PetDecoration.coin(id: 2001, icon: R.assetsImagesIcPetArm1, image: R.assetsImagesPetArm1, coin: 100),
      //   PetDecoration.coin(id: 2002, icon: R.assetsImagesIcPetArm2, image: R.assetsImagesPetArm2, coin: 100),
      //   PetDecoration.coin(id: 2003, icon: R.assetsImagesIcPetArm3, image: R.assetsImagesPetArm3, coin: 150),
      //   PetDecoration.coin(id: 2004, icon: R.assetsImagesIcPetArm4, image: R.assetsImagesPetArm4, coin: 200),
      // ]),
      // PetDecorationStyle.face(decorationList: [
      //   PetDecoration.def(id: 3000, icon: R.assetsImagesIcPetDef, image: R.assetsImagesPetFaceDef),
      //   PetDecoration.coin(id: 3001, icon: R.assetsImagesIcPetFace1, image: R.assetsImagesPetFace1, coin: 100),
      //   PetDecoration.coin(id: 3002, icon: R.assetsImagesIcPetFace2, image: R.assetsImagesPetFace2, coin: 100),
      //   PetDecoration.coin(id: 3003, icon: R.assetsImagesIcPetFace3, image: R.assetsImagesPetFace3, coin: 150),
      //   PetDecoration.coin(id: 3004, icon: R.assetsImagesIcPetFace4, image: R.assetsImagesPetFace4, coin: 200),
      //   PetDecoration.coin(id: 3005, icon: R.assetsImagesIcPetFace5, image: R.assetsImagesPetFace5, coin: 200),
      // ]),
      PetDecorationStyle.hat(decorationList: [
        PetDecoration.def(id: 4000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 4001, icon: R.assetsImagesIcPetHat1, image: R.assetsImagesPetHat1, coin: 100),
        PetDecoration.coin(id: 4002, icon: R.assetsImagesIcPetHat2, image: R.assetsImagesPetHat2, coin: 100),
        PetDecoration.coin(id: 4003, icon: R.assetsImagesIcPetHat3, image: R.assetsImagesPetHat3, coin: 150),
        PetDecoration.coin(id: 4004, icon: R.assetsImagesIcPetHat4, image: R.assetsImagesPetHat4, coin: 200),
        PetDecoration.coin(id: 4005, icon: R.assetsImagesIcPetHat5, image: R.assetsImagesPetHat5, coin: 200),
        PetDecoration.coin(id: 4006, icon: R.assetsImagesIcPetHat6, image: R.assetsImagesPetHat6, coin: 200),
      ]),
      PetDecorationStyle.glasses(decorationList: [
        PetDecoration.def(id: 5000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 5001, icon: R.assetsImagesIcPetGlasses1, image: R.assetsImagesPetGlasses1, coin: 100),
        PetDecoration.coin(id: 5002, icon: R.assetsImagesIcPetGlasses2, image: R.assetsImagesPetGlasses2, coin: 100),
        PetDecoration.coin(id: 5003, icon: R.assetsImagesIcPetGlasses3, image: R.assetsImagesPetGlasses3, coin: 150),
        PetDecoration.coin(id: 5004, icon: R.assetsImagesIcPetGlasses4, image: R.assetsImagesPetGlasses4, coin: 200),
      ]),
    ];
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
      showCoinsNotEnoughDialog(_model.context);
    }
  }

  void onAd(PetDecorationStyle style, PetDecoration decoration) async {
    FeedbackUtil.click();

    if (!_model.isComplete) {
      showPetNotUpgradeDialog(_model.context);
      return;
    }

    var result = await showRewarded(_model.context);
    if (!result) return;

    _unlockUse(style.id, decoration);
  }

  ///返回 true 表示显示通知， 返回false表示未显示
  Future<bool> updateLevel(int passLevel) async {
    if (passLevel <= _model.level) return false;

    _model.level = passLevel;

    bool isShowNotification = false;

    if (_model.level == petLevelSplit1) {
      //第1次裂开
      NotificationConfig.instance.showEggSplit1(_model.context);
      isShowNotification = true;
    } else if (_model.level == petLevelSplit2) {
      //第2次裂开
      NotificationConfig.instance.showEggSplit2(_model.context);
      isShowNotification = true;
    } else if (_model.level == petLevelSplit3) {
      //第3次裂开
      NotificationConfig.instance.showEggSplit3(_model.context);
      isShowNotification = true;
    }

    //完全体
    if (_model.level >= petCompleteLevel && !_model.isComplete) {
      umengEvent(name: 'pet_upgrade_complete', map: {'petLevel': '${_model.level}'});
      isShowNotification = true;

      showEggBrokenDialog(_model.context);

      _model.isComplete = true;
      _model.globalModel.logic.updatePetComplete(_model.isComplete);
    }

    _saveLevel();

    _model.refresh();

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
