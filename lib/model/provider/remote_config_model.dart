import 'dart:async';
import 'dart:math';

import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'admob_model.dart';

class RemoteConfigModel extends ChangeNotifier {
  RemoteConfig _remoteConfig;

  RemoteConfig get remoteConfig => _remoteConfig;

  ///表示是否显示该广告标签
  bool isShowLabel = false;

  int _rewardCount;

  int get rewardCount => _rewardCount;

  List<String> get configLevels => _remoteConfig.getString("specified_level").split(",");

  List<String> get rewardLevelList => _remoteConfig.getString("reward_level_list").split(",");

  List<String> get tutorialStory => _remoteConfig.getString("tutorial_story").split("_");

  List<String> get tutorialBall => _remoteConfig.getString("tutorial_ball").split("_");

  List<String> get tutorialFeature => _remoteConfig.getString("tutorial_feature").split("_");

  int get noTipTime => _remoteConfig.getInt("no_tip_time");

  int get countdownTime => _remoteConfig.getInt("countdown_time");

  int get defaultsRewardedNum => _remoteConfig.getInt("default_rewarded_num");

  int get levelRewardedNum => _remoteConfig.getInt("level_rewarded_num");

  bool get openModeStatistics => _remoteConfig.getBool("open_mode_statistics");

  int get titleTipMode => _remoteConfig.getInt("title_tip_mode");

  int get showInterstitialAfterLevel => _remoteConfig.getInt("show_interstitial_after_level");

  bool get showCartoon => _remoteConfig.getBool("show_cartoon");

  ///0表示显示，1表示不显示，2表示显示并且可以自由配置 3表示关闭并且可以自由配置。
  int get showCartoon2 => _remoteConfig.getInt("show_cartoon_2");

  bool get tipToSignInPage => _remoteConfig.getBool("tip_to_signin_page");

  int get timeLaterHideLevelTitle => _remoteConfig.getInt("time_later_hide_level_title");

  int get petEggBrokenGoSeeType => _remoteConfig.getInt("pet_egg_broken_go_see_type");

  //激励里面的内推 间隔时间
  int get internalWithinRewardedAdOffsetTime => _remoteConfig.getInt("internal_within_rewarded_ad_offset_time");

  Timer _timer;

  Random _random = Random();

  Future setupRemoteConfig(BuildContext context) async {
    if (_remoteConfig != null) {
      debugPrint("setupRemoteConfig");
      return null;
    }

    _remoteConfig = await RemoteConfig.instance;

    _remoteConfig.setConfigSettings(RemoteConfigSettings(debugMode: inProduction ? false : true));
    _remoteConfig.setDefaults(<String, dynamic>{
      //指定关卡,右上角
      "specified_level": "10,20,30,40,50,60,70,80,90",
      //未用提示前多少时间显示这个奖励label
      "no_tip_time": 20,
      //多少时间后关闭这个奖励label
      "countdown_time": 10,
      "default_rewarded_num": 2,
      "open_mode_statistics": false,
      "title_tip_mode": 2,
      "tutorial_story": "5_false",
      "tutorial_ball":"7_false",
      "tutorial_feature":"6_false",
      "reward_level_list": "",
      "level_rewarded_num": 1,
      "show_interstitial_after_level": 8,
      "show_cartoon": true,
      "show_cartoon_2": 2,
      "tip_to_signin_page": true,
      "time_later_hide_level_title": 8,
      "pet_egg_broken_go_see_type" : 1,
      "internal_within_rewarded_ad_offset_time" : 10,
    });
    try {
      await _remoteConfig.fetch();
      await _remoteConfig.activateFetched();
    } on FetchThrottledException catch (exception) {
      debugPrint(exception.toString());
    } catch (e) {
      debugPrint('Unable to fetch remote config. Cached or default values will be used');
    }

    Provider.of<GlobalModel>(context, listen: false).logic.getIsShowCartoon();
  }

  ///是否是在配置的关卡中
  void configLevel(BuildContext context, int level) {
    debugPrint(
        "configLevels --> ${configLevels.toString()} noTipTime--> $noTipTime countdownTime --> $countdownTime default_rewarded_num --> $defaultsRewardedNum show_cartoon_2--> $showCartoon2");

    if (_remoteConfig == null) {
      debugPrint("remoteConfig is null");
      return;
    }

    _timer?.cancel();
    if (configLevels.contains("$level")) {
      //当前是已经配置的关卡，此时开启20秒的倒计时,倒计时结束后显示该标签
      _timer = Timer(Duration(seconds: noTipTime), () async {
        ///只有在有激励广告的时候才可以显示
        if (Provider.of<AdMobModel>(context, listen: false).isRewarded) {
          //记录一下当前显示的次数，第一次显示一个，第二次显示2个，此后随机显示
          var spUtil = await SpUtil.instance;
          var count = spUtil.getInt(SharedPreferencesKeys.noTipLabelCount) ?? 0;
          spUtil.putInt(SharedPreferencesKeys.noTipLabelCount, count + 1);

          isShowLabel = true;
          _rewardCount = _getRewardCount(count);
          debugPrint("show label --> $_rewardCount");
          notifyListeners();

          //10秒后消失
          _timer = Timer(Duration(seconds: countdownTime), () {
            isShowLabel = false;
            debugPrint("not show label");
            notifyListeners();
          });
        }
      });
    }
  }

  int _getRewardCount(int count) {
    if (count == 0) {
      return 120;
    } else if (count == 1) {
      return 150;
    } else {
      return _random.nextInt(2) == 0 ? 120 : 150;
    }
  }

  void cancel() {
    _timer?.cancel();
    isShowLabel = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
