import 'package:bestBrain/model/provider/ad_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter_ad_manager_plugin/model/ad_manager.dart';
import 'package:flutter_ad_manager_plugin/model/bean/ad_detail_local.dart';

class AdLogic {
  AdModel _model;

  AdLogic(this._model);

  void init() async {
    await AdManager.instance.init(
      androidGoogleAppId: '1:114734547638:android:fad68edcd6fc47fd491c17',
      iOSGoogleAppId: '1:114734547638:ios:a3f33452e6a4c38d491c17',
      callback: () {
        updateHomeAd();
      },
    );

    ///创建内推表
//    AdManager.instance.createAppConfig(appName: "Brain draw");
  }

  Future updateHomeAd() async {
    umengEvent(name: "update_home_ad");
    _model.homeAdDetail = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
    _model.refresh();
  }

  void onHomeClickAd(AdDetailLocal ad) {
    umengEvent(name: 'home_ad', label: ad.packageName);
    FeedbackUtil.click();
    AdjustHelper.adjustTrackEvent(AdjustHelper.click_native_ad);
    AdManager.instance.clickAd(ad: ad);
  }
}
