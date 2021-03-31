import 'dart:io';

import 'package:adjust_sdk/adjust.dart';
import 'package:adjust_sdk/adjust_config.dart';
import 'package:adjust_sdk/adjust_event.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';

class AdjustHelper {
  static final String remove_ad_id = Platform.isAndroid ? "wjb475" : 'suqj63';
  static final String buy_tip_10 = Platform.isAndroid ? "hlfhco" : '9k3zs7';
  static final String buy_tip_20 = Platform.isAndroid ? "gjtppu" : 'mqfwds';
  static final String buy_tip_40 = Platform.isAndroid ? "lgrcqo" : '49oxgp';


  // 激励视频-总  展示
  static final String show_reward_id = "bom75a";
  // 激励视频-总  观看成功
  static final String get_reward_id = "axuwu6";
  // 插屏-总  展示
  static final String show_interstitial_id = "29u7iw";
  // banner-总  展示
  static final String show_banner_id = "fcdnv2";

  static final String open_level_1 = "txsz03";
  static final String pass_level_1 = "k312fy";
  static final String pass_level_2 = "h71x85";
  static final String pass_level_3 = "mhwh6r";
  static final String pass_level_4 = "58sca4";
  static final String pass_level_5 = "3qnj8j";
  static final String pass_level_6 = "r6ebhg";
  static final String pass_level_7 = "vim3zw";
  static final String pass_level_8 = "9wu8ft";
  static final String pass_level_9 = "2hlv6s";
  static final String pass_level_10 = "l7f1xx";
  static final String pass_level_15 = "3u7nqe";
  static final String pass_level_20 = "rl89cy";
  static final String pass_level_25 = "tjkvxh";
  static final String pass_level_30 = "3boep3";
  static final String pass_level_last = "awc5h5";

  static final String show_reward_fail = "1mdjq3";
  static final String reawrd_num = "aohzlb";

  static final String close_music = "6u35zb";
  static final String click_native_ad = "lcdxrk";
  static final String rating_statistical = "ncvead";
  static final String adltv = "yx69k9";

  static void initAdJust() {
    AdjustConfig config =
        new AdjustConfig('aax5762rjdhc', inProduction ? AdjustEnvironment.production : AdjustEnvironment.sandbox);
    Adjust.start(config);
  }

  static void adjustTrackEvent(String eventId) {
    debugPrint("adjustTrackEvent -- $eventId");
    AdjustEvent adjustEvent = new AdjustEvent(eventId);
    Adjust.trackEvent(adjustEvent);
  }

  ///关卡打点
  static void levelTrackEvent(int level) async {
    if (!await onlyOnceSp("level:$level")) {
      umengEvent(name: "pass_level", label: "$level");
      setOnlyOnceSp("level:$level");
    }
    switch (level) {
      case 1:
        if (!await onlyOnceSp(pass_level_1)) {
          adjustTrackEvent(pass_level_1);
          setOnlyOnceSp(pass_level_1);
        }
        break;
      case 2:
        if (!await onlyOnceSp(pass_level_2)) {
          adjustTrackEvent(pass_level_2);
          setOnlyOnceSp(pass_level_2);
        }
        break;
      case 3:
        if (!await onlyOnceSp(pass_level_3)) {
          adjustTrackEvent(pass_level_3);
          setOnlyOnceSp(pass_level_3);
        }
        break;
      case 4:
        if (!await onlyOnceSp(pass_level_4)) {
          adjustTrackEvent(pass_level_4);
          setOnlyOnceSp(pass_level_4);
        }
        break;
      case 5:
        if (!await onlyOnceSp(pass_level_5)) {
          adjustTrackEvent(pass_level_5);
          setOnlyOnceSp(pass_level_5);
        }
        break;
      case 6:
        if (!await onlyOnceSp(pass_level_6)) {
          adjustTrackEvent(pass_level_6);
          setOnlyOnceSp(pass_level_6);
        }
        break;
      case 7:
        if (!await onlyOnceSp(pass_level_7)) {
          adjustTrackEvent(pass_level_7);
          setOnlyOnceSp(pass_level_7);
        }
        break;
      case 8:
        if (!await onlyOnceSp(pass_level_8)) {
          adjustTrackEvent(pass_level_8);
          setOnlyOnceSp(pass_level_8);
        }
        break;
      case 9:
        if (!await onlyOnceSp(pass_level_9)) {
          adjustTrackEvent(pass_level_9);
          setOnlyOnceSp(pass_level_9);
        }
        break;
      case 10:
        if (!await onlyOnceSp(pass_level_10)) {
          adjustTrackEvent(pass_level_10);
          setOnlyOnceSp(pass_level_10);
        }
        break;
      case 15:
        if (!await onlyOnceSp(pass_level_15)) {
          adjustTrackEvent(pass_level_15);
          setOnlyOnceSp(pass_level_15);
        }
        break;
      case 20:
        if (!await onlyOnceSp(pass_level_20)) {
          adjustTrackEvent(pass_level_20);
          setOnlyOnceSp(pass_level_20);
        }
        break;
      case 25:
        if (!await onlyOnceSp(pass_level_25)) {
          adjustTrackEvent(pass_level_25);
          setOnlyOnceSp(pass_level_25);
        }
        break;
      case 30:
        if (!await onlyOnceSp(pass_level_30)) {
          adjustTrackEvent(pass_level_30);
          setOnlyOnceSp(pass_level_30);
        }
        break;
      default:
        break;
    }
  }

  static void adShowTrackEvent(String type, String name, String id) {
    try {
      AdjustEvent adjustEvent = AdjustEvent(adltv);
      adjustEvent.addCallbackParameter("ad_pid", id ?? "");
      adjustEvent.addCallbackParameter("ad_adtype", type ?? "");
      adjustEvent.addCallbackParameter("ad_adnet", name ?? "");
      adjustEvent.addCallbackParameter("ad_page", "default");
      adjustEvent.addCallbackParameter("ad_event", "1");
      adjustEvent.addCallbackParameter("ad_date", "${(DateTime.now().millisecondsSinceEpoch / 1000).floor()}");
      Adjust.trackEvent(adjustEvent);
    } catch (e) {
      print(e);
    }
  }

  static Future<bool> onlyOnceSp(String id) async {
    var spUtil = await SpUtil.instance;
    var b = spUtil.getBool(id) ?? false;
    return b;
  }

  static void setOnlyOnceSp(String id) async {
    var spUtil = await SpUtil.instance;
    spUtil.putBool(id, true);
  }
}
