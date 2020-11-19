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
      Scene(1, 10, R.assetsImagesScene1),
      Scene(2, 50, R.assetsImagesScene1),
      Scene(3, 80, R.assetsImagesScene1),
      Scene(4, 100, R.assetsImagesScene1),
      Scene(5, 120, R.assetsImagesScene1),
      Scene(6, 150, R.assetsImagesScene1),
      Scene(7, 200, R.assetsImagesScene1),
      Scene(8, 250, R.assetsImagesScene1),
      Scene(9, 300, R.assetsImagesScene1),
      Scene(10, 350, R.assetsImagesScene1),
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
