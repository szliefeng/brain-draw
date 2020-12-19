import 'package:bestBrain/model/bean/scene.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';

class HomeSceneLogic {
  HomeSceneModel _model;

  List<Scene> _sceneList;

  int _level;

  HomeSceneLogic(this._model);

  void getList() {
    _sceneList = [
      Scene.def(),
      Scene(level: 1, coin: 10, image: R.assetsImagesScene1, showFore: false),
      Scene(level: 2, coin: 20, image: R.assetsImagesScene2),
      Scene(level: 3, coin: 30, image: R.assetsImagesScene3),
      Scene(level: 4, coin: 40, image: R.assetsImagesScene4),
      Scene(level: 5, coin: 50, image: R.assetsImagesScene5),
      Scene(level: 6, coin: 60, image: R.assetsImagesScene6),
      Scene(level: 7, coin: 70, image: R.assetsImagesScene7),
      Scene(level: 8, coin: 80, image: R.assetsImagesScene8),
      Scene(level: 9, coin: 90, image: R.assetsImagesScene9),
      Scene(level: 10, coin: 100, image: R.assetsImagesScene10),
      Scene(level: 11, coin: 110, image: R.assetsImagesScene11, showFish: true),
      Scene(level: 12, coin: 120, image: R.assetsImagesScene12, showFish: true),
      Scene(level: 13, coin: 130, image: R.assetsImagesScene13, showFish: true),
      Scene(level: 14, coin: 140, image: R.assetsImagesScene14, showFish: true),
      Scene(level: 15, coin: 150, image: R.assetsImagesScene15, showFish: true),
      Scene(level: 16, coin: 160, image: R.assetsImagesScene16, showFish: true),
      Scene(level: 17, coin: 170, image: R.assetsImagesScene17, showFish: true),
      Scene(level: 18, coin: 180, image: R.assetsImagesScene18, showFish: true),
      Scene(level: 19, coin: 190, image: R.assetsImagesScene19, showFish: true),
      Scene(level: 20, coin: 200, image: R.assetsImagesScene20, showFish: true),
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

  Future<bool> onUpgrade() async {
    if (_model.isMax) return null;

    if (_model.playerModel.logic.useCoin(_model.upgradeScene.coin, method: '宠物场景升级')) {
      //升级成功
      _level++;
      getScene();
      getUpgradeScene();
      _model.refresh();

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
}
