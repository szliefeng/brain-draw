import 'package:bestBrain/model/bean/scene.dart';
import 'package:bestBrain/model/logic/home_pet_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_scene_tutorial.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class HomeSceneLogic {
  HomeSceneModel _model;

late   List<Scene> _sceneList;

late   int _level;

  HomeSceneLogic(this._model);

  void getList() {
    _sceneList = [
      Scene.def(),
      Scene(level: 1, coin: 10, showFore: false),
      Scene(level: 2, coin: 20),
      Scene(level: 3, coin: 30),
      Scene(level: 4, coin: 40),
      Scene(level: 5, coin: 50),
      Scene(level: 6, coin: 60),
      Scene(level: 7, coin: 70),
      Scene(level: 8, coin: 80),
      Scene(level: 9, coin: 90),
      Scene(level: 10, coin: 100),
      Scene(level: 11, coin: 110, showFish: true),
      Scene(level: 12, coin: 120, showFish: true),
      Scene(level: 13, coin: 130, showFish: true),
      Scene(level: 14, coin: 140, showFish: true),
      Scene(level: 15, coin: 150, showFish: true),
      Scene(level: 16, coin: 160, showFish: true),
      Scene(level: 17, coin: 170, showFish: true),
      Scene(level: 18, coin: 180, showFish: true),
      Scene(level: 19, coin: 190, showFish: true),
      Scene(level: 20, coin: 200, showFish: true),
    ];
  }

  Future getLevel() async {
    var sp = await SpUtil.instance;
    _level = sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
  }

  void getScene() {
    //检测等级是否超出最大值
    if (_level >= _sceneList.length) {
      _level = _sceneList.length - 1;
      _saveLevel();
    }

    _model.scene = _sceneList[_level];
  }

  void getUpgradeScene() {
    if (_level >= _sceneList.length - 1) {
      //当前等级已经是最大值
      _model.isMax = true;
      return;
    }

    _model.upgradeScene = _sceneList[_level + 1];
  }

  Future<bool?> onUpgrade() async {
    if (_model.isMax) return null;

    if (_model.playerModel.logic.useCoin(_model.upgradeScene!.coin, method: '宠物场景升级')) {
      var sp = await SpUtil.instance;
      var customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
      var scene = Provider.of<PetModel>(_model.context!, listen: false).logic.level2SceneLevel(customsPass);
      //升级成功
      _level++;
      getScene();
      getUpgradeScene();
      _model.refresh();

      debugPrint('xsw level: $_level  scene: $scene');
      if (_level == scene) {
        Provider.of<HomePetModel>(_model.context!, listen: false).logic.showPetComeBack();
      }
      _saveLevel();
      return true;
    } else {
      //金币不足
      return false;
    }
  }

  void _saveLevel() async {
    var sp = await SpUtil.instance;
    sp.putInt(SharedPreferencesKeys.sceneLevel, _level);
  }

  void showPetRewardedTip(int index) {
    _model.petRewardedTipIndex = index;
    _model.refresh();
  }

  void petRewardedTipComplete() {
    _model.petRewardedTipIndex = 0;
    _model.refresh();
  }

  Future showUpgradeTutorial() async {
    var sp = await SpUtil.instance;
    var homeTutorial = sp.getBool(SharedPreferencesKeys.homeSceneTutorial) ?? false;
    if (homeTutorial) {
      Provider.of<HomePetModel>(_model.context!, listen: false).logic.showSceneTutorialSpeak();
      return;
    }

    Provider.of<AdMobModel>(_model.context!, listen: false).logic.updateAllowBannerStatus(false);

    umengEvent(name: 'show_scene_tutorial');

    TutorialCoachMark(_model.context!, opacityShadow: 0.76, paddingFocus: 0, targets: [
      TargetFocus(
        keyTarget: HomeSceneModel.upgradeKey,
        fullScreenTap: true,
        identify: 1,
        contents: [
          ContentTarget(child: HomeSceneTutorial()),
        ],
      ),
    ], clickTarget: (target) {
      Provider.of<HomePetModel>(_model.context!, listen: false).logic.onSceneUpgrade();
    }, finish: () async {
      umengEvent(name: 'home_scene_tutorial_complete');
      sp.putBool(SharedPreferencesKeys.homeSceneTutorial, true);
      Provider.of<HomePetModel>(_model.context!, listen: false).logic.showSceneTutorialSpeak();
      Provider.of<AdMobModel>(_model.context!, listen: false).logic.updateAllowBannerStatus(true);
    })
      ..show();
  }
}
