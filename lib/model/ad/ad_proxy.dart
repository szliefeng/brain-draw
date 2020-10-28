import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

//显示插屏广告 回调
void showInterstitial(BuildContext context, {VoidCallback onNext, VoidCallback onNoAd}) {
  AdMobLogic logic = Provider.of<AdMobModel>(context, listen: false).logic;
  logic.showInterstitialAd(callback: InterstitialCallback(onNext: onNext, onNoAd: onNoAd ?? onNext));
}

////显示插屏广告 Future
Future<bool> showInterstitialFuture(BuildContext context) async {
  //关卡等级满足条件才显示插屏
  var sp = await SpUtil.instance;
  var currentLevel = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
  var showAdLevel = Provider.of<RemoteConfigModel>(context, listen: false).showInterstitialAfterLevel - 1;
  if (currentLevel < showAdLevel) return false;

  Completer<bool> completer = Completer();
  showInterstitial(context, onNext: () => completer.complete(true), onNoAd: () => completer.complete(false));
  return completer.future;
}

//显示激励广告
Future<bool> showRewarded(BuildContext context) {
  AdjustHelper.adjustTrackEvent(AdjustHelper.reawrd_num);
  umengEvent(name: "showRewarded_all");

  Completer<bool> completer = Completer();

  Provider.of<AdMobModel>(context, listen: false).logic.showRewardedAd(
        callback: RewardedCallback(
          onNext: () {
            completer.complete(true);
            StatisticalOneDayUtils.instance.addRewardCount();
          },
          onCancel: () {
            completer.complete(false);
          },
          onNoAd: () {
            showToast(S.of(context).ad_not_ready);
            completer.complete(false);
          },
        ),
      );

  return completer.future;
}
