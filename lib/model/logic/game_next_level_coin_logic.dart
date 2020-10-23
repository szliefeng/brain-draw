import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_next_level_coin_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';

class GameNextLevelCoinLogic {
  GameNextLevelCoinModel _model;

  GameNextLevelCoinLogic(this._model);

  Future getScale() async {
    var sp = await SpUtil.instance;
    //根据没有看广告次数 给金币倍数， 然后记录次数

    _model.scale = 2;
  }

  void rewardCoin() {
    _model.playerModel.logic.addCoin(_model.coin);
  }

  void onAd() async {
    var result = await showRewarded(_model.context);

    if (result) {
      //看了广告，次数归零
      _model.playerModel.logic.addCoin(_model.coin * (_model.scale - 1));

      _model.showAdButton = false;
      _model.coin *= _model.scale;
      _model.refresh();
    }
  }
}
