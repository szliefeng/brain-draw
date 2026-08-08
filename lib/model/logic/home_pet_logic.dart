import 'dart:async';
import 'dart:math';

import 'package:bestBrain/dialog/egg_broken_dialog/egg_broken_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:dio/dio.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class HomePetLogic {
  HomePetModel _model;

late   Timer _tipTimer;

  HomePetLogic(this._model);

  Future showPetWelcome() async {
    if (_model.petModel.isComplete != true) return;

    var sp = await SpUtil.instance;

    var petWelcomeCount = sp.getInt(SharedPreferencesKeys.petWelcomeCount) ?? 0;
    sp.putInt(SharedPreferencesKeys.petWelcomeCount, petWelcomeCount + 1);

    String text;
    if (petWelcomeCount == 0) {
      text = Random().nextInt(2) == 0 ? S.of(_model.context!).pet_welcome1 : S.of(_model.context!).pet_welcome2;
    } else if (petWelcomeCount == 1) {
      text = S.of(_model.context!).pet_welcome3;
    } else {
      text = S.of(_model.context!).welcome_back;
    }

    speak([RichTextData(text)]);
  }

  Future<bool> _isShowPetBroken() async {
    var spUtil = await SpUtil.instance;
    var showPetBroken = spUtil.getBool(SharedPreferencesKeys.showPetBroken) ?? false;
    if (showPetBroken || _model.petModel.isComplete != true) {
      return false;
    }
    return true;
  }

  Future<bool> showPetBroken() async {
    var isShow = await _isShowPetBroken();
    if (isShow) {
      _model.homeModel.logic.onChangePage(PAGE_PET, isDoSomeThing: false);
      await showEggBrokenDialog(_model.context!);
    }
    return isShow;
  }

  void onSceneUpgrade() async {
    if (_model.isUpgrade) return;
    FeedbackUtil.click();

    _model.homeModel.logic.playWave();
    var result = await _model.homeSceneModel.logic.onUpgrade();
    if (result == false) {
      //金币不足
      var isShow = await Provider.of<PetUpgradeNoCoinModel>(_model.context!, listen: false).showNoCoinDialog(_model.context!);
      if (!isShow) {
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

  Future showSpeak() async{
    if (_model.showUpgradeTip) return;

    if (!_model.showSpeak) {
      umengEvent(name: "click_pet_speak", label: 'pet_page');
      _model.showSpeak = true;
      _model.refresh();

      await Provider.of<PetModel>(_model.context!, listen: false).logic.changeSpeak();
      _delayCancelTip(status: 3);
    }
  }

  Future<bool> showSceneTutorialSpeak() async {
    if (_model.showUpgradeTip) return false;

    var sp = await SpUtil.instance;
    var level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    var sceneLevel = sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
    var scene = Provider.of<PetModel>(_model.context!, listen: false).logic.level2SceneLevel(level);

    if (!_model.showSpeak && sceneLevel < scene && level > 16) {
      _model.showSpeak = true;
      _model.refresh();

      Provider.of<PetModel>(_model.context!, listen: false).logic.setSpeak([RichTextData('需要场景$scene级，我才回去')]);
      _delayCancelTip(status: 3);
      return true;
    }
    return false;
  }

  void showPetComeBack() {
    if (_model.showUpgradeTip) return;

    if (!_model.showSpeak) {
      _model.showSpeak = true;
      _model.refresh();

      Provider.of<PetModel>(_model.context!, listen: false).logic.setSpeak([RichTextData(S.of(_model.context!).duck_is_back_to_help_you)]);
      _delayCancelTip(status: 3);
    }
  }

  void _showUpgradeTip(PetUpgradeTip tip, {bool isGuide = false}) {
    if (_model.showUpgradeTip || _model.showSpeak) return;

    if (!_model.showUpgradeTip) {
      _model.showUpgradeTip = true;
      _model.petSceneUpgradeTip = tip;
      _model.refresh();
    }
    if (isGuide) {
      _delayCancelTip(status: 1, time: 5);
    } else {
      _delayCancelTip(status: 1);
    }
  }

  void reverseTip() {
    _model.showUpgradeTip = false;
    _model.showSpeak = false;
    _model.refresh();
    _model.upgradeTipController?.reverse();
    _model.speakController?.reverse();
  }

  void hideUpgradeTip() {
    _model.showUpgradeTip = false;
    _model.refresh();
  }

  void hideSpeak() {
    _model.showSpeak = false;
    _model.refresh();
  }

  void _delayCancelTip({int? status, int time = 3, VoidCallback? onDismiss}) {
    _tipTimer?.cancel();
    _tipTimer = Timer(Duration(seconds: time), () {
      if (status == 1) {
        _model.upgradeTipController?.reverse();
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

  ///显示冒泡提示
  void showPetChallengeAllLockTip() {
    _model.showAllLockPetChallengeTip = true;
    _model.refresh();

    Timer(3.seconds, () {
      _model.showAllLockPetChallengeTip = false;
      _model.refresh();
    });
  }

  // 下一次装扮升级等级 提示
  Future<bool> _showNextDecorationUpgradeTip() async {
    if (_model.petModel.isDecorationMax || _model.petModel.decorationLevel <= 0) return false;

    var sp = await SpUtil.instance;
    var isTip = sp.getBool(SharedPreferencesKeys.homePetDecorationNextUpgradeTip) ?? false;
    if (isTip) return false;

    var nextUpgradeLevel = _model.petModel.logic.decorationLevel2PetLevel(_model.petModel.decorationLevel + 1);
    if (nextUpgradeLevel <= 0) return false;

    var afterLevel = nextUpgradeLevel - _model.petModel.level;
    speak([
      RichTextData(S.of(_model.context!).pass_level_new_clothes_tip_before),
      RichTextData(S.of(_model.context!).number_levels(afterLevel), color: Colors.red),
      RichTextData(S.of(_model.context!).pass_level_new_clothes_tip_after),
    ]);

    sp.putBool(SharedPreferencesKeys.homePetDecorationNextUpgradeTip, true);

    return true;
  }

  void speak(List<RichTextData> dataList) {
    _model.homeModel.logic.playWave();
    _model.petModel.logic.setSpeak(dataList);

    _model.showSpeak = true;
    _model.speakController?.forward(from: 0);
    _model.refresh();

    _delayCancelTip(status: 3);
  }

  void onResume() async {
    if (_model.homeModel.page != PAGE_PET) return;

    if (_model.petModel.isComplete != true) return;
    if (await _isShowPetBroken()) return;

    reverseTip();
    upgradeFinish();

    var spUtil = await SpUtil.instance;
    if (!(spUtil.getBool(SharedPreferencesKeys.showUpgradeGuide) ?? false)) {
      await spUtil.putBool(SharedPreferencesKeys.showUpgradeGuide, true);
      _showUpgradeTip(PetUpgradeTip.guide, isGuide: true);
      return;
    }

    if (await _showNextDecorationUpgradeTip()) return;

    showSpeak();
  }
}
