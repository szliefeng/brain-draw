import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

////显示插屏广告
Future<bool> showInterstitial(BuildContext context, String adPosition) async {
  //关卡等级满足条件才显示插屏
  var sp = await SpUtil.instance;
  var currentLevel = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
  var showAdLevel = Provider.of<RemoteConfigModel>(context, listen: false).showInterstitialAfterLevel;
  if (currentLevel < showAdLevel) return false;

  var globalModel = Provider.of<GlobalModel>(context, listen: false);
  if (globalModel.interstitialLevelCount < 3) {
    debugPrint('globalModel.interstitialLevelCount');
    return false;
  }

  Completer<bool> completer = Completer();

  Provider.of<AdMobModel>(context, listen: false).logic.showInterstitialComposeAd(
        callback: InterstitialCallback(adPosition,
          onNext: () {
            globalModel.interstitialLevelCount = 0;
            completer.complete(true);
          },
          onNoAd: () => completer.complete(false),
          onRepeat: () {
            debugPrint('InterstitialCallback  onRepeat');
            completer.complete(false);
          },
        ),
      );

  return completer.future;
}

//显示激励广告
Future<bool> showRewarded(BuildContext context, String adPosition, {int? gameMode}) {
  Completer<bool> completer = Completer();

  Provider.of<AdMobModel>(context, listen: false).logic.showRewardedComposeAd(
      callback: RewardedCallback(adPosition,
        onNext: () {
          completer.complete(true);
          umengEvent(name: "show_Rewarded_game_mode", map: {"mode" : "$gameMode", "status" : "complete", 'adPosition': adPosition});
          StatisticalOneDayUtils.instance.addRewardCount();
          Provider.of<PetRewardedLevelModel>(context,listen: false).rewardedResetCount(gameMode!);
        },
        onCancel: () {
          umengEvent(name: "show_Rewarded_game_mode", map: {"mode" : "$gameMode", "status" : "close", 'adPosition': adPosition});
          completer.complete(false);
        },
        onNoAd: () {
          umengEvent(name: "show_Rewarded_game_mode", map: {"mode" : "$gameMode", "status" : "noAd", 'adPosition': adPosition});
          showToast(S.of(context).ad_not_ready);
          completer.complete(false);
        },
        onRepeat: () {
          debugPrint('RewardedCallback  onRepeat');
          completer.complete(false);
        },
        onShowReward: () {
          debugPrint("show Reward");
          umengEvent(name: "show_Rewarded_game_mode", map: {"mode" : "$gameMode", "status" : "all", 'adPosition': adPosition});
        },
        onShowSuccess: (type) {
          debugPrint("onShowSuccess --> $type");
          umengEvent(name: "show_Rewarded_game_mode", map: {"mode" : "$gameMode", "type" : type, "status" : "success", 'adPosition': adPosition});
        }
      ));

  return completer.future;
}
