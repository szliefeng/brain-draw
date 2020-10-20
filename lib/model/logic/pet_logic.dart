import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/r.dart';

class PetLogic {
  PetModel _model;

  PetLogic(this._model);

  void getPetDecorationStyleList() {
    _model.list = [
      PetDecorationStyle.pot(decorationList: [
        PetDecoration.def(id: 1000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 1001, icon: R.assetsImagesIcPetDef, coin: 100),
      ]),
      PetDecorationStyle.body(decorationList: [
        PetDecoration.def(id: 2000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 2001, icon: R.assetsImagesIcPetDef, coin: 200),
        PetDecoration.coin(id: 2002, icon: R.assetsImagesIcPetDef, coin: 300),
      ]),
      PetDecorationStyle.face(decorationList: [
        PetDecoration.def(id: 3000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 3001, icon: R.assetsImagesIcPetDef, coin: 400),
        PetDecoration.coin(id: 3002, icon: R.assetsImagesIcPetDef, coin: 500),
        PetDecoration.coin(id: 3003, icon: R.assetsImagesIcPetDef, coin: 600),
      ]),
      PetDecorationStyle.hat(decorationList: [
        PetDecoration.def(id: 4000, icon: R.assetsImagesIcPetDef),
        PetDecoration.coin(id: 4001, icon: R.assetsImagesIcPetDef, coin: 700),
        PetDecoration.coin(id: 4002, icon: R.assetsImagesIcPetDef, coin: 800),
        PetDecoration.coin(id: 4003, icon: R.assetsImagesIcPetDef, coin: 900),
        PetDecoration.coin(id: 4004, icon: R.assetsImagesIcPetDef, coin: 1000),
      ]),
    ];
  }

  void initSelectIdMap() {
    _model.selectIdMap = {};
    _model.list.forEach((style) => _model.selectIdMap.putIfAbsent(style.id, () => -1));
  }

  void initUnlockIdMap() {
    _model.unlockIdMap = {};
    _model.list.forEach((style) => _model.unlockIdMap.putIfAbsent(style.id, () => []));
  }

  Future getData() async {
    var sp = await SpUtil.instance;

    _model.list.forEach((style) {
      _model.unlockIdMap[style.id] = sp.getStringList('unlock_${style.id}')?.map((e) => int.tryParse(e) ?? -1)?.toList() ?? [];
      _model.selectIdMap[style.id] = sp.getInt('select_${style.id}') ?? -1;

      if (!_verifyValid(style.id)) _model.selectIdMap[style.id] = -1;
    });
  }

  void onUse(String styleId, PetDecoration decoration) async {
    _model.selectIdMap[styleId] = decoration.id;
    _model.refresh();

    _saveSelectId(styleId);
  }

  void onBuy(String styleId, PetDecoration decoration) async {
    //判断金币数量

    //不足，提示金币不足

    //足够，扣除相应金币，

    _unlockUse(styleId, decoration.id);
  }

  void onAd(String styleId, PetDecoration decoration) async {
    var result = await showRewarded(_model.context);
    if (!result) return;

    _unlockUse(styleId, decoration.id);
  }

  void onTab(int index) {
    if (_model.tabIndex == index) return;

    _model.tabIndex = index;
    _model.refresh();
  }

  //解锁并使用
  void _unlockUse(String styleId, int decorationId) {
    if (!_model.unlockIdMap.containsKey(decorationId)) _model.unlockIdMap[styleId].add(decorationId);
    _model.selectIdMap[styleId] = decorationId;
    _model.refresh();

    _saveUnlockIdList(styleId);
    _saveSelectId(styleId);
  }

  //验证当前使用的是否合法
  bool _verifyValid(String styleId) {
    return _model.unlockIdMap[styleId].contains(_model.selectIdMap[styleId]) || _model.selectIdMap[styleId] == -1;
  }

  Future _saveSelectId(String styleId) async {
    var sp = await SpUtil.instance;
    return sp.putInt('select_$styleId', _model.selectIdMap[styleId]);
  }

  Future _saveUnlockIdList(String styleId) async {
    var sp = await SpUtil.instance;
    return sp.putStringList('unlock_$styleId', _model.unlockIdMap[styleId].map((e) => '$e').toList());
  }
}
