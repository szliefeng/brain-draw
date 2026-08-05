import 'dart:async';
import 'dart:io';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/ad/admob_ad_manager.dart';
import 'package:bestBrain/model/bean/admob_bean.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:facebook_app_events/facebook_app_events.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/model/ad_manager.dart';

import 'package:package_info_plus/package_info_plus.dart';

import '../../utils/time_util.dart';
import '../sp/shared_preferences.dart';
import '../sp/shared_preferences_keys.dart';

abstract class AdManagerCallback {
  void onLoadSucceeded(String type);

  void onShow(String type, String name, String id);

  void onClosed(String type);

  void onRewarded(String type);

  void onShowError(String type);

  void onCallEcpm(String type, String name, String id,int ecpm);
}

abstract class IAdManager {
  void init(AdManagerCallback callback);

  void showInterstitial();

  void showRewarded();

  void showBanner();

  Future<bool> isReadyInterstitial();

  Future<bool> isReadyRewarded();

  Future<bool> isReadyBanner();

  Future<int> getBannerHeight();

  void hideBanner();

  void dispose();
}

class AdMobLogic implements AdManagerCallback {
  /// ---------------------------------------------------------------------

  final bool _isRemoveRewarded = false; //购买了去广告或vip用户是否移除激励广告

  /// ---------------------------------------------------------------------

  static const String AD_TYPE_BANNER = 'banner';
  static const String AD_TYPE_INTERSTITIAL = 'interstitial';
  static const String AD_TYPE_VIDEO = 'video';

  AdMobModel _model;

  bool _isShowBanner = false;

  bool _isRewardedState = false;

  RewardedCallback? _rewardedCallback;
  InterstitialCallback? _interstitialCallback;

  AdMob? _adMob;

  //是否满足时间显示广告
  bool _isShowInterstitialAd = false;
  bool _isShowRewardedAd = false;

  //激励里面的内推
  bool _isShowRewardedAdInternal = false;

  bool _isRemoveAd = false; //购买去广告 或 vip去广告

  //用于测试时，打开关闭广告；
  bool _isShowAd = true;

late   Timer _timer;
  Timer? _interstitialTimer;
  Timer? _rewardedTimer;
  Timer? _rewardedInternalTimer;

  //是否允许显示banner  进入内推页面的时候 不能显示banner
  bool _allowDisplayBanner = true;

late   List<IAdManager> _adManagerList;

  AdMobLogic(this._model);

  void getConfig() async {
    var snapshot = await FirebaseFirestore.instance.collection('ad').doc(Platform.isIOS ? 'admob_ios' : 'admob').get().catchError((e) => debugPrint('admob error:$e'));

    if (snapshot == null || snapshot.data() == null) {
      debugPrint('没有获取到admob 10s后重新获取');
      //如果没有获取到数据 10s后重新获取
      _timer?.cancel();
      _timer = Timer(Duration(seconds: 10), () => getConfig());

      //第一次获取失败 使用默认配置
      if (_adMob == null) {
        debugPrint('第一次获取失败，使用默认配置');
        _adMob = AdMob(true, true, true, 40, 0, ['1.000'], 1);
        _updateConfig();
      }

      //创建表
      // AdMob adMob = AdMob(true, true, true, 40, 0, ['1.000'], 1);
      // await FirebaseFirestore.instance.collection('ad').doc(Platform.isIOS ? 'admob_ios' : 'admob').set(adMob.toJson()).catchError((e)=>debugPrint('上传错误: $e'));
      // debugPrint('上传 result: ');
      return;
    }

    debugPrint('admob data: ${snapshot.data()}');

    _adMob = AdMob.fromJson(snapshot.data()!);

    //测试用
    // _adMob = AdMob(true, true, true, 0, 0, ['1.000'], 1);

    _updateConfig();
  }

  void initAd() {
    //优先级高的排前面
    _adManagerList = [
      new AdMobAdManager(_model.context!)..init(this),
    ];
  }

  _updateState() {
    _updateBannerState();
    _updateInterstitialState();
    _updateRewardedState();
  }

  updatePayState() async {
    _isRemoveAd = _model.payModel.isVip || _model.payModel.isPayRemoveAd;

    _updateConfig();
  }

  _updateConfig() async {
    if (_adMob == null) return;

    debugPrint('_updateConfig  ${_adMob!.toJson()}');

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String versionName = packageInfo.version;

    _model.isVersionNameBlockAd = _adMob!.block_ad_version_name.contains(versionName);

    if (_adMob!.show_banner && !_isRemoveAd) {
      _showBanner();
    } else {
      _isShowBanner = false;
      _adManagerList?.forEach((element) => element.hideBanner());
    }

    _updateState();
    _model.refresh();

    if (_interstitialTimer == null) delayChangeShowInterstitial();
    if (_rewardedTimer == null) _delayChangeShowRewarded();
    if (_rewardedInternalTimer == null) _delayChangeShowRewardedInternal();
  }

  //延时间隔时间，改为true
  delayChangeShowInterstitial() {
    _isShowInterstitialAd = false;

    _interstitialTimer?.cancel();
    _interstitialTimer = Timer(Duration(seconds: _adMob!.insert_ad_offset_time), () {
      _isShowInterstitialAd = true;

      _updateInterstitialState();
    });
  }

  //延时间隔时间，改为true
  _delayChangeShowRewarded() {
    _isShowRewardedAd = false;

    _rewardedTimer?.cancel();
    _rewardedTimer = Timer(Duration(seconds: _adMob!.rewarded_ad_offset_time), () {
      _isShowRewardedAd = true;

      _updateRewardedState();
    });
  }

  //延时间隔时间，改为true
  _delayChangeShowRewardedInternal() {
    _isShowRewardedAdInternal = false;

    _rewardedInternalTimer?.cancel();
    _rewardedInternalTimer = Timer(Duration(seconds: _model.remoteConfigModel.internalWithinRewardedAdOffsetTime), () {
      _isShowRewardedAdInternal = true;

      _updateRewardedState();
    });
  }

  void showInterstitialAd({InterstitialCallback? callback}) async {
    if (_interstitialCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    _interstitialCallback = callback;
    if (await _interstitialReady()) {
      var day = await _model.globalModel.logic.getDateAndDayTag();
      umengEvent(name: 'showad_success', map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEvent(name: 'showad_complete', map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEventLocale(name: "showInterstitial_success", map: {'adPosition': callback!.adPosition, 'day': '$day'});

      for (IAdManager iAdManager in _adManagerList) {
        if (await iAdManager.isReadyInterstitial()) {
          iAdManager.showInterstitial();
          return;
        }
      }
    } else {
      umengEventLocale(name: "showInterstitial_fail", map: {'fail_status': await _getInterstitialNoAdType(), 'adPosition': callback!.adPosition});
      _noInterstitialAd();
    }
  }

  void showRewardedAd({RewardedCallback? callback}) async {
    if (_rewardedCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    umengEvent(name: "showRewarded_all");

    _rewardedCallback = callback;
    if (await _rewardedReady()) {
      var day = await _model.globalModel.logic.getDateAndDayTag();
      umengEvent(name: 'showad_success', map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEventLocale(name: "showRewarded_success", map: {'adPosition': callback!.adPosition, 'day': '$day'});

      for (IAdManager iAdManager in _adManagerList) {
        if (await iAdManager.isReadyRewarded()) {
          _rewardedCallback?.onShowSuccess?.call("video");
          iAdManager.showRewarded();
          return;
        }
      }
    } else {
      umengEventLocale(name: "showRewarded_fail", map: {"fail_status": await _getRewardedNoAdType(), 'adPosition': callback!.adPosition});

      _noRewardedAd();
    }
  }

  void _rewardedSuccess() {
    _rewardedCallback?.onNext?.call();
    _rewardedCallback = null;

    //获取奖励的时候，也重置插屏的倒计时
    delayChangeShowInterstitial();
  }

  void _rewardedCancel() {
    _rewardedCallback?.onCancel?.call();
    _rewardedCallback = null;
  }

  void _noRewardedAd() {
    _rewardedCallback?.onNoAd?.call();
    _rewardedCallback = null;
  }

  void _noInterstitialAd() {
    _interstitialCallback?.onNoAd?.call();
    _interstitialCallback = null;
  }

  void _closeInterstitialAd() {
    _interstitialCallback?.onNext?.call();
    _interstitialCallback = null;

    delayChangeShowInterstitial();
  }

  // 插屏 > 内推
  void showInterstitialComposeAd({InterstitialCallback? callback}) async {
    if (_interstitialCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    _interstitialCallback = callback;

    var day = await _model.globalModel.logic.getDateAndDayTag();
    if (await _interstitialReady()) {
      //显示插屏
      umengEvent(name: 'showad_success', map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEvent(name: 'showad_complete', map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEventLocale(name: "showInterstitial_success", map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEventLocale(name: "showInterstitial_compose_success", map: {'type': 'interstitial', 'adPosition': callback!.adPosition, 'day': '$day'});

      for (IAdManager iAdManager in _adManagerList) {
        if (await iAdManager.isReadyInterstitial()) {
          iAdManager.showInterstitial();
          return;
        }
      }
    } else {
      umengEventLocale(name: "showInterstitial_fail", map: {'fail_status': await _getInterstitialNoAdType(), 'adPosition': callback!.adPosition, 'day': '$day'});

      if (await _interstitialInternalReady()) {
        //显示内推
        var adDetailLocal = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
        if (adDetailLocal != null) {
          umengEventLocale(name: "showInterstitial_compose_success", map: {'type': 'internal', 'adPosition': _interstitialCallback!.adPosition, 'day': '$day'});
          await PageConfig.instance.startInternalAdPage(_model.context!, adDetailLocal: adDetailLocal);

          _closeInterstitialAd();
        } else {
          _noInterstitialAd();
        }

        _updateState();
      } else {
        _noInterstitialAd();
      }
    }
  }

  // 激励 > 插屏 > 内推
  void showRewardedComposeAd({RewardedCallback? callback}) async {
    if (_rewardedCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    _rewardedCallback = callback;

    var day = await _model.globalModel.logic.getDateAndDayTag();

    umengEvent(name: "showRewarded_all", map: {'adPosition': _rewardedCallback!.adPosition, 'day': '$day'});
    _rewardedCallback?.onShowReward?.call();

    if (await _rewardedReady()) {
      //显示激励广告
      umengEvent(name: 'showad_success', map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEventLocale(name: "showRewarded_success", map: {'adPosition': callback!.adPosition, 'day': '$day'});
      umengEventLocale(name: "showRewarded_compose_success", map: {'type': 'video', 'adPosition': callback!.adPosition, 'day': '$day'});

      for (IAdManager iAdManager in _adManagerList) {
        if (await iAdManager.isReadyRewarded()) {
          _rewardedCallback?.onShowSuccess?.call("video");
          iAdManager.showRewarded();
          return;
        }
      }
    } else {
      umengEventLocale(name: "showRewarded_fail", map: {"fail_status": await _getRewardedNoAdType(), 'adPosition': callback!.adPosition, 'day': '$day'});

      if (await _rewardedInterstitialReady()) {
        //显示插屏
        umengEventLocale(name: "showRewarded_compose_success", map: {'type': 'interstitial', 'adPosition': callback!.adPosition, 'day': '$day'});

        for (IAdManager iAdManager in _adManagerList) {
          if (await iAdManager.isReadyInterstitial()) {
            _rewardedCallback?.onShowSuccess?.call("interstitial");
            iAdManager.showInterstitial();
            return;
          }
        }
      } else if (await _rewardedInternalReady()) {
        //显示内推
        var adDetailLocal = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
        if (adDetailLocal != null) {
          umengEventLocale(name: "showRewarded_compose_success", map: {'type': 'internal', 'adPosition': _rewardedCallback!.adPosition, 'day': '$day'});
          _rewardedCallback?.onShowSuccess?.call("internal");
          await PageConfig.instance.startInternalAdPage(_model.context!, adDetailLocal: adDetailLocal, seconds: 10);
          _rewardedSuccess();

          _delayChangeShowRewardedInternal();
          _delayChangeShowRewarded();
        } else {
          _noRewardedAd();
        }

        _updateState();
      } else {
        _noRewardedAd();
      }
    }
  }

  void _showBanner() async {
    if (await _bannerReady()) {
      debugPrint("show banner");
      umengEventLocale(name: "showBanner_success");
      for (IAdManager iAdManager in _adManagerList) {
        if (await iAdManager.isReadyBanner()) {
          _model.bannerHeight = await iAdManager.getBannerHeight();
          _model.refresh();
          iAdManager.showBanner();
          return;
        }
      }
    } else {
      umengEventLocale(name: "showBanner_fail", map: {'fail_status': await _getBannerNoAdType()});
    }
  }

  //是否允许显示banner  进入内推页面的时候 不能显示banner
  void updateAllowBannerStatus(bool status) {
    _allowDisplayBanner = status;
    if (status) {
      _showBanner();
    } else {
      _isShowBanner = false;
      _adManagerList?.forEach((element) => element.hideBanner());
    }

    _updateBannerState();
  }

  void dispose() {
    _timer?.cancel();
    _interstitialTimer?.cancel();
    _rewardedTimer?.cancel();
    _rewardedInternalTimer?.cancel();
  }

  _updateBannerState() async {
    bool state = _isShowBanner;

    if (_model.isBanner == state) return;

    _model.isBanner = state;

    _model.refresh();
  }

  _updateInterstitialState() async {
    bool state = await _interstitialComposeReady();

    if (_model.isInterstitial == state) return;

    _model.isInterstitial = state;

    debugPrint('_updateInterstitialState ${_model.isInterstitial}');

    _model.refresh();
  }

  _updateRewardedState() async {
    bool state = await _rewardedComposeReady();

    if (_model.isRewarded == state) return;

    _model.isRewarded = state;

    debugPrint('_updateRewardedState ${_model.isRewarded}');

    _model.refresh();
  }

  Future<bool> _isReadyBanner() async {
    for (IAdManager iAdManager in _adManagerList) {
      if (await iAdManager.isReadyBanner()) {
        return true;
      }
    }

    return false;
  }

  Future<bool> _isReadyRewarded() async {
    for (IAdManager iAdManager in _adManagerList) {
      if (await iAdManager.isReadyRewarded()) {
        return true;
      }
    }

    return false;
  }

  Future<bool> _isReadyInterstitial() async {
    for (IAdManager iAdManager in _adManagerList) {
      if (await iAdManager.isReadyInterstitial()) {
        return true;
      }
    }

    return false;
  }

  Future<bool> _bannerReady() async => _adMob != null && !_model.isVersionNameBlockAd && _adMob!.show_banner && !_isRemoveAd && _isShowAd && await _isReadyBanner() && _allowDisplayBanner;

  Future<bool> _interstitialReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob!.show_insert_ad && _isShowInterstitialAd && !_isRemoveAd && _isShowAd && await _isReadyInterstitial();

  Future<bool> _rewardedReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob!.show_rewarded_ad && _isShowRewardedAd && !(_isRemoveAd && _isRemoveRewarded) && _isShowAd && await _isReadyRewarded();

  //激励里面的插屏
  Future<bool> _rewardedInterstitialReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob!.show_rewarded_ad && _isShowRewardedAd && !(_isRemoveAd && _isRemoveRewarded) && _isShowAd && await _isReadyInterstitial();

  //激励里面的内推
  Future<bool> _rewardedInternalReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob!.show_rewarded_ad && _isShowRewardedAd && _isShowRewardedAdInternal && !(_isRemoveAd && _isRemoveRewarded) && _isShowAd;

  Future<bool> _rewardedComposeReady() async => await _rewardedReady() || await _rewardedInterstitialReady() || await _rewardedInternalReady();

  //插屏里面的内推
  Future<bool> _interstitialInternalReady() async => _adMob != null && !_model.isVersionNameBlockAd && _adMob!.show_insert_ad && _isShowInterstitialAd && !_isRemoveAd && _isShowAd;

  Future<bool> _interstitialComposeReady() async => await _interstitialReady() || await _interstitialInternalReady();

  Future<String> _getRewardedNoAdType() async {
    if (_adMob == null) {
      //没有获取到admob表
      return 'firebase_no_data';
    } else if (_model.isVersionNameBlockAd) {
      //admob表屏蔽了当前版本的广告
      return 'firebase_block_ad_version';
    } else if (!_adMob!.show_rewarded_ad) {
      //admob表关闭了激励广告
      return 'firebase_close_rewarded';
    } else if (!_isShowRewardedAd) {
      //不满足admob表设置的间隔时间
      return 'offset_time_false';
    } else if (_isRemoveAd && _isRemoveRewarded) {
      //购买了去广告并且同时去掉激励广告
      return 'remove_ad';
    } else if (!_isShowAd) {
      //测试版关闭了广告
      return 'dev_test_close_ad';
    } else if (!await _isReadyRewarded()) {
      //没有填充
      return 'no_ad';
    }

    return 'unknown';
  }

  Future<String> _getInterstitialNoAdType() async {
    if (_adMob == null) {
      //没有获取到admob表
      return 'firebase_no_data';
    } else if (_model.isVersionNameBlockAd) {
      //admob表屏蔽了当前版本的广告
      return 'firebase_block_ad_version';
    } else if (!_adMob!.show_insert_ad) {
      //admob表关闭了插屏广告
      return 'firebase_close_insert_ad';
    } else if (!_isShowInterstitialAd) {
      //不满足admob表设置的间隔时间
      return 'offset_time_false';
    } else if (_isRemoveAd) {
      //购买了去广告
      return 'remove_ad';
    } else if (!_isShowAd) {
      //测试版关闭了广告
      return 'dev_test_close_ad';
    } else if (!await _isReadyInterstitial()) {
      //没有填充
      return 'no_ad';
    }

    return 'unknown';
  }

  Future<String> _getBannerNoAdType() async {
    if (_adMob == null) {
      //没有获取到admob表
      return 'firebase_no_data';
    } else if (_model.isVersionNameBlockAd) {
      //admob表屏蔽了当前版本的广告
      return 'firebase_block_ad_version';
    } else if (!_adMob!.show_banner) {
      //admob表关闭了banner广告
      return 'firebase_close_banner_ad';
    } else if (_isRemoveAd) {
      //购买了去广告
      return 'remove_ad';
    } else if (!_isShowAd) {
      //测试版关闭了广告
      return 'dev_test_close_ad';
    } else if (!await _isReadyBanner()) {
      //没有填充
      return 'no_ad';
    } else if (_isShowBanner) {
      return 'already_show';
    }

    return 'unknown';
  }

  @override
  void onClosed(String type) async {
    if (type == AD_TYPE_BANNER) {
      // _isShowBanner = false;
    } else if (type == AD_TYPE_INTERSTITIAL) {
      _closeInterstitialAd();
      if (_rewardedCallback != null) _rewardedSuccess();
    } else if (type == AD_TYPE_VIDEO) {
      if (_isRewardedState) {
        _isRewardedState = false;

        var day = await _model.globalModel.logic.getDateAndDayTag();
        umengEvent(name: 'showad_complete', map: {'adPosition': _rewardedCallback!.adPosition, 'day': '$day'});
        umengEventLocale(name: "showRewarded_complete", map: {'adPosition': _rewardedCallback!.adPosition, 'day': '$day'});

        _rewardedSuccess();
      } else {
        umengEventLocale(name: "showRewarded_fail", map: {"fail_status": "close"});

        _rewardedCancel();
      }

      _delayChangeShowRewarded();
    }

    _updateState();
  }

  @override
  void onLoadSucceeded(String type) {
    if (type == AD_TYPE_BANNER && !_isShowBanner) {
      _showBanner();
    }
    _updateState();
  }

  @override
  void onRewarded(String type) {
    if (type == AD_TYPE_VIDEO) {
      _isRewardedState = true;
    }

    _updateState();
  }

  @override
  void onShow(String type, String name, String id) {
    if (type == AD_TYPE_BANNER) {
      _isShowBanner = true;
    } else if (type == AD_TYPE_VIDEO) {
      _isRewardedState = false;
    } else if (type == AD_TYPE_INTERSTITIAL) {}
    _updateState();
  }



  //打点关卡
  static final ecpmlist = [10000,20000,30000,40000,50000,60000,70000,100000,200000,300000,400000,500000,600000,700000];
  static final ecpmNamelist = ["001","002","003","004","005","006","007","01","02","03","04","05","06","07"];

  static final facebookAppEvents = FacebookAppEvents();


  @override
  void onCallEcpm(String type, String name, String id,int ecpm) async{
    var sp = await SpUtil.instance;
    // var AdCompleteCount = sp.getInt(SharedPreferencesKeys.AdCompleteCount) ?? 0;
    // AdCompleteCount++;
    // sp.putInt(SharedPreferencesKeys.AdCompleteCount, AdCompleteCount);

    var AdCompleteEcpmTotal = sp.getInt(SharedPreferencesKeys.AdCompleteEcpmTotal) ?? 0;
    AdCompleteEcpmTotal = AdCompleteEcpmTotal + ecpm ;
    sp.putInt(SharedPreferencesKeys.AdCompleteEcpmTotal, AdCompleteEcpmTotal);

    var differenceDays = await getDifferenceDays(SharedPreferencesKeys.signInTime, DateTime.now().millisecondsSinceEpoch);
    debugPrint('onCallEcpm ecpm $ecpm AdCompleteEcpmTotal=$AdCompleteEcpmTotal differenceDays=$differenceDays');

    for (int i = 0; i < ecpmlist.length; i++) {
      if( AdCompleteEcpmTotal>=ecpmlist[i]) {
        // 1天内
        if(differenceDays < 1) {

          //24上报过0.3了，一天内累计超过0.3达到下个阈值（譬如0.4）才会打印0.4，永远不会再打印0.3
          var ispost = sp.getBool("ad_value24_" + ecpmNamelist[i]) ?? false;

          if(!ispost){
            umengEvent(name: "ad_value24_" + ecpmNamelist[i]);
            facebookAppEvents.logEvent(name: "ad_value24_" + ecpmNamelist[i]);
            debugPrint('onCallEcpm type $type ecpm $ecpm differenceDays=$differenceDays ad_value24_${ecpmlist[i]}');
            sp.putBool("ad_value24_" + ecpmNamelist[i], true);
          }

        }

        // 2天内
        if(differenceDays < 2) {
          //24上报过0.3了，一天内累计超过0.3达到下个阈值（譬如0.4）才会打印0.4，永远不会再打印0.3
          var ispost = sp.getBool("ad_value48_" + ecpmNamelist[i]) ?? false;

          if(!ispost) {
            for (int j = 0; j < (i+1); j++) {

              umengEvent(name: "ad_value48_" + ecpmNamelist[j]);
              facebookAppEvents.logEvent(name: "ad_value48_" + ecpmNamelist[j]);
              debugPrint(
                  'onCallEcpm type $type ecpm $ecpm differenceDays=$differenceDays j $j ad_value48_${ecpmlist[j]}');
            }
            sp.putBool("ad_value48_" + ecpmNamelist[i], true);

          }
        }
      }
    }


    if (type == AD_TYPE_BANNER) {
      debugPrint('onShow AD_TYPE_BANNER $ecpm');
    } else if (type == AD_TYPE_VIDEO) {
      debugPrint('onShow AD_TYPE_VIDEO $ecpm');

    } else if (type == AD_TYPE_INTERSTITIAL) {
      debugPrint('onShow AD_TYPE_INTERSTITIAL $ecpm');
    }
  }


  @override
  void onShowError(String type) {
    if (type == AD_TYPE_BANNER) {
    } else if (type == AD_TYPE_VIDEO) {
      _rewardedCallback?.onNoAd?.call();
      _rewardedCallback = null;
    } else if (type == AD_TYPE_INTERSTITIAL) {
      _interstitialCallback?.onNoAd?.call();
      _interstitialCallback = null;
    }
  }
}

typedef OnShowSuccess = void Function(String type);

class RewardedCallback {
  String adPosition;

  VoidCallback? onNext;
  VoidCallback? onCancel;
  VoidCallback? onNoAd;
  VoidCallback? onRepeat;
  VoidCallback? onShowReward;
  OnShowSuccess? onShowSuccess;

  RewardedCallback(this.adPosition, {this.onNext, this.onCancel, this.onNoAd, this.onRepeat, this.onShowReward, this.onShowSuccess});
}

class InterstitialCallback {
  String adPosition;

  VoidCallback? onNoAd;
  VoidCallback? onNext;
  VoidCallback? onRepeat;

  InterstitialCallback(this.adPosition, {this.onNoAd, this.onNext, this.onRepeat});
}
