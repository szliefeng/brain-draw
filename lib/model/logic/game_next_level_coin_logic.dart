import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_next_level_coin_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';

class GameNextLevelCoinLogic {
  GameNextLevelCoinModel _model;

  GameNextLevelCoinLogic(this._model);

  Future getScale() async {
    var sp = await SpUtil.instance;
    //根据没有看广告次数 给金币倍数， 然后记录次数
    var nextLevelNoVideo = sp.getInt(SharedPreferencesKeys.nextLevelNoVideo) ?? 0;
    sp.putInt(SharedPreferencesKeys.nextLevelNoVideo, nextLevelNoVideo + 1);

    //1-10
    var number = nextLevelNoVideo % 10 + 1;

    debugPrint('nextLevelNoVideo:  $nextLevelNoVideo   number: $number');

    if (number >= 10) {
      _model.scale = 9;
    } else if (number >= 8) {
      _model.scale = 7;
    } else if (number >= 6) {
      _model.scale = 5;
    } else if (number >= 4) {
      _model.scale = 3;
    } else {
      _model.scale = 2;
    }
  }

  void rewardCoin() {
    _model.playerModel.logic.addCoin(_model.coin);
  }

  void onAd() async {
    FeedbackUtil.click();

    var result = await showRewarded(_model.context);

    if (result) {
      umengEvent(name: 'game_next_level_coin_ad_complete', map: {'scale': '${_model.scale}'});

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
