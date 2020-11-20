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
      Scene(level: 2, coin: 50, image: R.assetsImagesScene2),
      Scene(level: 3, coin: 80, image: R.assetsImagesScene3),
      Scene(level: 4, coin: 100, image: R.assetsImagesScene4),
      Scene(level: 5, coin: 120, image: R.assetsImagesScene5),
      Scene(level: 6, coin: 150, image: R.assetsImagesScene6, showFish: true),
      Scene(level: 7, coin: 200, image: R.assetsImagesScene7, showFish: true),
      Scene(level: 8, coin: 250, image: R.assetsImagesScene8, showFish: true),
      Scene(level: 9, coin: 300, image: R.assetsImagesScene9, showFish: true),
      Scene(level: 10, coin: 350, image: R.assetsImagesScene10, showFish: true),
    ];
  }

  Future getLevel() async {
    var sp = await SpUtil.instance;
    _level = sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
  }

  void getScene() {
    //检测等级是否超出最大值10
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

    if (_model.playerModel.logic.useCoin(_model.upgradeScene.coin)) {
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
