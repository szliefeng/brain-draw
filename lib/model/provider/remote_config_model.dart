import 'dart:async';
import 'dart:math';

import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/random_level_list.dart';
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

  int get noTipTime => _remoteConfig.getInt("no_tip_time");

  int get countdownTime => _remoteConfig.getInt("countdown_time");

  int get defaultsRewardedNum => _remoteConfig.getInt("default_rewarded_num");

  int get levelRewardedNum => _remoteConfig.getInt("level_rewarded_num");

  bool get openModeStatistics => _remoteConfig.getBool("open_mode_statistics");

  int get titleTipMode => _remoteConfig.getInt("title_tip_mode");

  int get showInterstitialAfterLevel => _remoteConfig.getInt("show_interstitial_after_level");

  bool get quietCartoon => _remoteConfig.getBool("quiet_cartoon");

  bool get tipToSignInPage => _remoteConfig.getBool("tip_to_signin_page");

  int get timeLaterHideLevelTitle => _remoteConfig.getInt("time_later_hide_level_title");

  int get petEggBrokenGoSeeType => _remoteConfig.getInt("pet_egg_broken_go_see_type");

  //激励里面的内推 间隔时间
  int get internalWithinRewardedAdOffsetTime => _remoteConfig.getInt("internal_within_rewarded_ad_offset_time");

  bool get showSpringEntrance => _remoteConfig.getBool('show_spring_entrance');

  int get recognitionNumber => _remoteConfig.getInt('recognition_number');

  List<String> get timingLevelList => _remoteConfig.getString("timing_level_list").trim().split(",");

  List<BaseGameBean> _levelList;

  List<BaseGameBean> get levelList => _levelList;

  Timer _timer;

  Random _random = Random();

  Future setupRemoteConfig(BuildContext context) async {
    if (_remoteConfig != null) {
      debugPrint("setupRemoteConfig");
      return null;
    }

    _remoteConfig = await RemoteConfig.instance;

    _remoteConfig.setConfigSettings(RemoteConfigSettings());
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
      "reward_level_list": "",
      "level_rewarded_num": 1,
      "show_interstitial_after_level": 10,
      "quiet_cartoon": true,
      "tip_to_signin_page": true,
      "time_later_hide_level_title": 8,
      "pet_egg_broken_go_see_type": 1,
      "internal_within_rewarded_ad_offset_time": 10,
      "recognition_number": 5,
      "remote_level_order": "apple,line_swing,leaf,mouth,ladder,balance_beam,jail,erase_stone,erase_bucket,traffic_light,soccer_ball,pillow,tooth,wheel,television,shower_curtain,rain,erase_num_4,erase_glass,sock,nail,line_parking,circle_archery,sun,banana,safety_helmet,nose,erase_leaves,erase_water,basketball,spider,belt,lightning,scissors_nose_hair,matches,stethoscope,coffee_cup,alarm_clock,balloon,erase_peeping,skull,birthday_cake,wristwatch,shovel,vase,scissors,suitcase,megaphone,tornado,erase_thief,washing_machine,hot_air_balloon,toilet_plug,bone,razor,lid,sword,campfire,eyeglasses,play_key,skirt,flashlight,light_bulb,mountain,traffic_light_old_lady,warning_sign,fish,ice_cream,microphone,mosquito,spoon,sun_flower,tooth_people,pliers,cloud,dishwasher,eraser,lightning_rob,mouse_computer,rain_ball,sun_vampire,picture_frame,key,cat,power_outlet,fire_hydrant,carrot,eye,saxophone,umbrella,penguin,hammer,water,lattice,remote_control,parachute,hot_dog,barn,sleeping_bag,lighthouse,magnifier,moon,snorkel,telescope,hook,toothpaste,cursor,tennis_racquet,light_bulb_edison,banknote,scissors_parachute,snowman,hamburger,mosquito_swatter,rollerskates,syringe,submarine,keyboard,broom,flip_flops,grass,axe,mushroom,screwdriver,glove,multiple_barbershop,multiple_crow_drinks_water,hour_hand,knife,rope,mineral_water,wifi,mouth_crowd,bowtie,camel,crown,drums,finger,cello,hoop,dog,envelope,flower,helicopter,mailbox,onion,hockey_puck,rake",
      "timing_level_list": "",
      "show_spring_entrance": false,
    });

    Provider.of<GlobalModel>(context, listen: false).logic.getIsNotQuietCartoon();
    generateRemoteLevelList();
    await RandomLevelList.getInstance().firstInit(this);

    try {
      await _remoteConfig.fetch();
      var bool = await _remoteConfig.activateFetched();
      if (bool) {
        generateRemoteLevelList();
        await RandomLevelList.getInstance().firstInit(this);
      }
    } on FetchThrottledException catch (exception) {
      debugPrint(exception.toString());
    } catch (e) {
      debugPrint('Unable to fetch remote config. Cached or default values will be used');
    }

    /// 需要重新实现
    /// 所有的奖励关卡 +60
    // if (_rewardLevelList.length > 0) {
    //   var first = int.tryParse(_rewardLevelList.first);
    //   // 存在配置的奖励关卡  并且第一个是小于60的
    //   if (first != null && first < 60) {
    //     // 就全部+60
    //     _rewardLevelList = _rewardLevelList.map((e) {
    //       int number = int.tryParse(e);
    //       if (number != null) {
    //         return '${number + 1}';
    //       }
    //       return e;
    //     }).toList();
    //   }
    // }
  }

  ///是否是在配置的关卡中
  void configLevel(BuildContext context, int level) {
    debugPrint(
        "configLevels --> ${configLevels.toString()} noTipTime--> $noTipTime countdownTime --> $countdownTime default_rewarded_num --> $defaultsRewardedNum");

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
        }
      });
    }
  }

  void generateRemoteLevelList() {
    debugPrint('generateRemoteLevelList');
    _levelList = [];
    try {
      var list = _remoteConfig.getString("remote_level_order").trim().split(",");
      var origin = gameNormalList.toList();

      for (var tag in list) {
        var first = origin.firstWhere((element) => element.umentTag == tag, orElse: () => null);
        if (first != null) {
          _levelList.add(first);
          origin.remove(first);
        }
      }
      if (origin.isNotEmpty) {
        _levelList.addAll(origin);
      }
    } catch (e) {
      _levelList.clear();
      _levelList = gameNormalList.toList();
    }
  }

  int _getRewardCount(int count) {
    if (count == 0) {
      return 1;
    } else if (count == 1) {
      return 2;
    } else {
      return _random.nextInt(2) + 1;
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
