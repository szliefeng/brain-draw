import 'package:adjust_sdk/adjust.dart';
import 'package:adjust_sdk/adjust_config.dart';
import 'package:adjust_sdk/adjust_event.dart';
import 'package:bestBrain/config/build_config.dart';

class AdjustHelper {
  static final String remove_ad_id = "wjb475";
  static final String show_reward_id = "bom75a";
  static final String get_reward_id = "axuwu6";
  static final String show_interstitial_id = "29u7iw";
  static final String show_banner_id = "fcdnv2";
  static final String open_level_1 = "txsz03";
  static final String pass_level_1 = "k312fy";
  static final String pass_level_3 = "mhwh6r";
  static final String pass_level_5 = "3qnj8j";
  static final String pass_level_10 = "l7f1xx";
  static final String pass_level_20 = "rl89cy";
  static final String pass_level_30 = "3boep3";
  static final String pass_level_last = "awc5h5";

  static final String buy_tip_10 = "hlfhco";
  static final String buy_tip_20 = "gjtppu";
  static final String buy_tip_40 = "lgrcqo";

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
    AdjustEvent adjustEvent = new AdjustEvent(eventId);
    Adjust.trackEvent(adjustEvent);
  }

  ///关卡打点
  static void levelTrackEvent(int level) {
    switch (level) {
      case 1:
        adjustTrackEvent(pass_level_1);
        break;
      case 3:
        adjustTrackEvent(pass_level_3);
        break;
      case 5:
        adjustTrackEvent(pass_level_5);
        break;
      case 10:
        adjustTrackEvent(pass_level_10);
        break;
      case 20:
        adjustTrackEvent(pass_level_20);
        break;
      case 30:
        adjustTrackEvent(pass_level_30);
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
      Adjust.trackEvent(adjustEvent);
    } catch (e) {
      print(e);
    }
  }
}
