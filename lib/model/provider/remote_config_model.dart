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

  //是否显示圣诞关卡的入口
  bool get showChristmasEntrance => _remoteConfig.getBool('show_christmas_entrance');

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
      "reward_level_list": "",
      "level_rewarded_num": 1,
      "show_interstitial_after_level": 10,
      "quiet_cartoon": true,
      "tip_to_signin_page": true,
      "time_later_hide_level_title": 8,
      "pet_egg_broken_go_see_type": 1,
      "internal_within_rewarded_ad_offset_time": 10,
      "show_christmas_entrance": false,
      "recognition_number": 5,
      "remote_level_order": "apple,rope,line,leaf,mouth,banana,necklace,canoe,circle,watermelon,ladder,balance beam,cage,jail,traffic light,soccer ball,wheel,pillow,square,tooth,donut,television,shower curtain,rain,sock,shoe,nail,matches,parking line,tennis racquet,lollipop,sword,nose,popsicle,candle,belt,bandage,bench,keyboard,skull,scissors,spider,lightning,coffee cup,mug,alarm clock,balloon,basketball,birthday cake,wristwatch,shovel,vase,wine bottle,wine glass,suitcase,megaphone,tornado,stethoscope,washing machine,paint can,barn,passport,hot air balloon,toilet plug,broom,bone,dumbbell,whale,crocodile,razor,mailbox,frying pan,spoon,lid,flying saucer,purse,sun,lion,campfire,eyeglasses,play key,harp,triangle,clock,skirt,tent,flashlight,sleeping bag,light bulb,mountain,warning sign,fish,ice cream,microphone,mosquito,peanut,pliers,cloud,pond,dishwasher,power outlet,eraser,door,computer mouse,mouse,picture frame,key,cat,fire hydrant,carrot,string bean,eye,saxophone,umbrella,penguin,hammer,water,river,ocean,lattice,fence,stitches,remote control,parachute,hot dog,lighthouse,magnifier,moon,snorkel,telescope,hook,ear,leg,toothpaste,marker,pencil,cursor,axe,safety helmet,hat,helmet,banknote,snowman,hamburger,mosquito swatter,rollerskates,syringe,submarine,flip flops,grass,mushroom,screwdriver,glove,blueberry,hair dryer,hour hand,knife,mineral water,wifi,rainbow,bowtie,camel,crown,drums,finger,cello,pear,hoop,dog,envelope,flower,helicopter,onion,hockey puck,rake",
      "timing_level_list": "",
    });

    Provider.of<GlobalModel>(context, listen: false).logic.getIsNotQuietCartoon();
    generateRemoteLevelList();
    RandomLevelList.getInstance().firstInit(this);

    try {
      await _remoteConfig.fetch();
      await _remoteConfig.activateFetched();
    } on FetchThrottledException catch (exception) {
      debugPrint(exception.toString());
    } catch (e) {
      debugPrint('Unable to fetch remote config. Cached or default values will be used');
    }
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
