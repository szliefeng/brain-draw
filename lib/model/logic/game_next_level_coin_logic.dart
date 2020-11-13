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

  void getShowAdButton() {
    _model.showAdButton = _model.adMobModel.isRewarded;
  }

  Future getAdCoin() async {
    if (!_model.showAdButton) return;

    var sp = await SpUtil.instance;
    //根据没有看广告次数 给金币倍数， 然后记录次数
    var nextLevelNoVideo = sp.getInt(SharedPreferencesKeys.nextLevelNoVideo) ?? 0;
    sp.putInt(SharedPreferencesKeys.nextLevelNoVideo, nextLevelNoVideo + 1);

    //1-10
    var number = nextLevelNoVideo % 10 + 1;

    debugPrint('nextLevelNoVideo:  $nextLevelNoVideo   number: $number');

    if (number >= 10 && _model.coin < 300) {
      _model.adCoin = 250;
    } else if (number >= 8 && _model.coin < 300) {
      _model.adCoin = 200;
    } else if (number >= 6) {
      _model.adCoin = 150;
    } else if (number >= 4) {
      _model.adCoin = 110;
    } else {
      _model.adCoin = 0;
      _model.showAdButton = false;
    }

    if (!_model.isNewLevel) _model.adCoin ~/= 2;

    if (_model.showAdButton) umengEvent(name: 'game_next_level_coin_ad_show', map: {'adCoin': '${_model.adCoin}'});
  }

  void rewardCoin() {
    _model.playerModel.logic.addCoin(_model.coin);
  }

  void onAd() async {
    FeedbackUtil.click();

    var result = await showRewarded(_model.context);

    if (result) {
      umengEvent(name: 'game_next_level_coin_ad_complete', map: {'adCoin': '${_model.adCoin}'});

      _model.playerModel.logic.addCoin(_model.adCoin);

      _model.showAdButton = false;
      _model.coin += _model.adCoin;
      _model.refresh();

      //看了广告，次数归零
      var sp = await SpUtil.instance;
      sp.putInt(SharedPreferencesKeys.nextLevelNoVideo, 0);
    }
  }
}
