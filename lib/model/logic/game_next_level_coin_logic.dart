import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_next_level_coin_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class GameNextLevelCoinLogic {
  GameNextLevelCoinModel _model;

  GameNextLevelCoinLogic(this._model);

  void getShowAdButton() {
    _model.showAdButton = _model.adMobModel.isRewarded;
  }

  Future getScale() async {
    if (!_model.showAdButton) return;

    var sp = await SpUtil.instance;
    //根据没有看广告次数 给金币倍数， 然后记录次数
    var nextLevelNoVideo = sp.getInt(SharedPreferencesKeys.nextLevelNoVideo) ?? 0;
    sp.putInt(SharedPreferencesKeys.nextLevelNoVideo, nextLevelNoVideo + 1);

    //1-10
    var number = nextLevelNoVideo % 10 + 1;

    debugPrint('nextLevelNoVideo:  $nextLevelNoVideo   number: $number');

    if (number >= 10) {
      _model.scale = 8;
    } else if (number >= 8) {
      _model.scale = 6;
    } else if (number >= 6) {
      _model.scale = 4;
    } else if (number >= 4) {
      _model.scale = 2;
    } else {
      _model.scale = 1;
      _model.showAdButton = false;
    }

    if(_model.showAdButton) umengEvent(name: 'game_next_level_coin_ad_show', map: {'scale': '${_model.scale}'});
  }

  void rewardCoin() {
    _model.playerModel.logic.addCoin(_model.coin);
  }

  void onAd({int gameMode}) async {
    FeedbackUtil.click();
    debugPrint("gameMode --> $gameMode");

    var result = await showRewarded(_model.context);

    if (result) {
      debugPrint("result");
      umengEvent(name: 'game_next_level_coin_ad_complete', map: {'scale': '${_model.scale}','mode':'gameMode: $gameMode'});

      _model.playerModel.logic.addCoin(_model.coin * (_model.scale - 1));

      _model.showAdButton = false;
      _model.coin *= _model.scale;
      _model.refresh();

      //看了广告，次数归零
      var sp = await SpUtil.instance;
      sp.putInt(SharedPreferencesKeys.nextLevelNoVideo, 0);
    }
  }
}
