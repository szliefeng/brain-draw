import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

////显示插屏广告
Future<bool> showInterstitial(BuildContext context) async {
  //关卡等级满足条件才显示插屏
  var sp = await SpUtil.instance;
  var currentLevel = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
  var showAdLevel = Provider.of<RemoteConfigModel>(context, listen: false).showInterstitialAfterLevel - 1;
  if (currentLevel < showAdLevel) return false;

  Completer<bool> completer = Completer();

  Provider.of<AdMobModel>(context, listen: false).logic.showInterstitialComposeAd(
        callback: InterstitialCallback(
          onNext: () => completer.complete(true),
          onNoAd: () => completer.complete(false),
          onRepeat: () {
            debugPrint('InterstitialCallback  onRepeat');
            completer.complete(false);
          },
          onInvalid: () {
            debugPrint('InterstitialCallback  onInvalid');
            completer.complete(false);
          },
        ),
      );

  return completer.future;
}

//显示激励广告
Future<bool> showRewarded(BuildContext context) {
  Completer<bool> completer = Completer();

  Provider.of<AdMobModel>(context, listen: false).logic.showRewardedComposeAd(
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
          onRepeat: () {
            debugPrint('RewardedCallback  onRepeat');
            completer.complete(false);
          },
          onInvalid: () {
            debugPrint('RewardedCallback  onInvalid');
            completer.complete(false);
          },
        ),
      );

  return completer.future;
}
