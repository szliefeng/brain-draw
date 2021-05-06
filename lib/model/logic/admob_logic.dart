import 'dart:async';
import 'dart:io';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/bean/admob_bean.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:connectivity/connectivity.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

import 'package:flutter_qxplay_plugin/flutter_qxplay_plugin.dart';
import 'package:package_info/package_info.dart';

class AdMobLogic {
  AdMobModel _model;

  /// ---------------------------------------------------------------------

  //qxplay  sdk  app_key
  static const _iosAppKey = 'a7nqjhebafxxwdmwacbzjmr1';

  final bool _isRemoveRewarded = false; //购买了去广告或vip用户是否移除激励广告

  /// ---------------------------------------------------------------------

  bool _isShowBanner = false;

  bool _isRewardedState = false;

  RewardedCallback _rewardedCallback;
  InterstitialCallback _interstitialCallback;

  AdMob _adMob;

  //是否满足时间显示广告
  bool _isShowInterstitialAd = false;
  bool _isShowRewardedAd = false;

  //激励里面的内推
  bool _isShowRewardedAdInternal = false;

  bool _isRemoveAd = false; //购买去广告 或 vip去广告

  //用于测试时，打开关闭广告；
  bool _isShowAd = true;

  Timer _timer;
  Timer _interstitialTimer;
  Timer _rewardedTimer;
  Timer _rewardedInternalTimer;

  //是否允许显示banner  进入内推页面的时候 不能显示banner
  bool _allowDisplayBanner = true;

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
//      AdMob adMob = AdMob(true, true, true, 10, 0, ['1.000'], 1);
//      await Firestore.instance.collection('ad').document(Platform.isIOS ? 'admob_ios' : 'admob').setData(adMob.toJson()).catchError((e)=>debugPrint('上传错误: $e'));
//      debugPrint('上传 result: ');
      return;
    }

    debugPrint('admob data: ${snapshot.data()}');

    _adMob = AdMob.fromJson(snapshot.data());

    //测试用
    // _adMob = AdMob(true, true, true, 0, 0, ['1.000'], 1);

    _updateConfig();
  }

  void initAd() {
    if (!inProduction) {
      FlutterQxplayPlugin.setDebug(!inProduction);
      FlutterQxplayPlugin.setAdmobTestId('E070B8C94BE8BBA70E89AB62A1DB6D74'); //mi 9
      FlutterQxplayPlugin.setFacebookTestId('f9b2bff6-1450-4396-9530-328e7c0fc5e1'); //mi 9

      // FlutterQxplayPlugin.setAdmobTestId('D38166120DF2219B22CC1082D4BC8E62'); //mi 8
      // FlutterQxplayPlugin.setFacebookTestId('c8d41d44-da29-4ad9-ba6a-8103200a9a9d'); //mi 8
    }

    FlutterQxplayPlugin.adListener(
      log: !inProduction,
      onLoadSucceeded: (type, name, id) {
        if (type == FlutterQxplayPlugin.TYPE_BANNER) {
          _showBanner();
        }
        _updateState();
      },
      onError: (type, name, id, msg) {},
      onShow: (type, name, id) {
        if (type == FlutterQxplayPlugin.TYPE_BANNER) {
          _isShowBanner = true;
          AdjustHelper.adjustTrackEvent(AdjustHelper.show_banner_id);
          BuriedPointUtils.instance.addBannerCount();
        } else if (type == FlutterQxplayPlugin.TYPE_VIDEO) {
          _isRewardedState = false;
          AdjustHelper.adjustTrackEvent(AdjustHelper.show_reward_id);
          BuriedPointUtils.instance.addRewardedCount();
          BuriedPointUtils.instance.gtAdButtonClick('激励', _rewardedCallback?.adPosition);
        } else if (type == FlutterQxplayPlugin.TYPE_INTERSTITIAL) {
          AdjustHelper.adjustTrackEvent(AdjustHelper.show_interstitial_id);
          BuriedPointUtils.instance.addInterstitialCount();
          BuriedPointUtils.instance.gtAdButtonClick('插屏', _rewardedCallback?.adPosition);
        }
        AdjustHelper.adShowTrackEvent(type, name, id);
        _updateState();
      },
      onClosed: (type, name, id) {
        if (type == FlutterQxplayPlugin.TYPE_BANNER) {
          // _isShowBanner = false;
        } else if (type == FlutterQxplayPlugin.TYPE_INTERSTITIAL) {
          _closeInterstitialAd();
          if (_rewardedCallback != null) _rewardedSuccess();

          SystemChrome.restoreSystemUIOverlays();
        } else if (type == FlutterQxplayPlugin.TYPE_VIDEO) {
          if (_isRewardedState) {
            _isRewardedState = false;

            umengEventLocale(name: "showRewarded_complete", map: {'adPosition': _rewardedCallback?.adPosition});
            AdjustHelper.adjustTrackEvent(AdjustHelper.get_reward_id);

            _rewardedSuccess();
          } else {
            umengEventLocale(name: "showRewarded_fail", map: {"fail_status": "close", 'adPosition': _rewardedCallback?.adPosition});

            _rewardedCancel();
          }

          _delayChangeShowRewarded();
          SystemChrome.restoreSystemUIOverlays();
        }

        _updateState();
      },
      onRewarded: (type, name, id) {
        if (type == FlutterQxplayPlugin.TYPE_VIDEO) {
          _isRewardedState = true;
        }

        _updateState();
      },
    );

    FlutterQxplayPlugin.init(iosAppKey: _iosAppKey);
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

    debugPrint('_updateConfig  ${_adMob.toJson()}');

    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String versionName = packageInfo.version;

    _model.isVersionNameBlockAd = _adMob.block_ad_version_name.contains(versionName);

    if (_adMob.show_banner && !_isRemoveAd) {
      _showBanner();
    } else {
      _isShowBanner = false;
      FlutterQxplayPlugin.hideBanner();
    }

    _updateState();
    _model.refresh();

    if (_interstitialTimer == null) _delayChangeShowInterstitial();
    if (_rewardedTimer == null) _delayChangeShowRewarded();
    if (_rewardedInternalTimer == null) _delayChangeShowRewardedInternal();
  }

  //延时间隔时间，改为true
  _delayChangeShowInterstitial() {
    _isShowInterstitialAd = false;

    _interstitialTimer?.cancel();
    _interstitialTimer = Timer(Duration(seconds: _adMob.insert_ad_offset_time), () {
      _isShowInterstitialAd = true;

      _updateInterstitialState();
    });
  }

  //延时间隔时间，改为true
  _delayChangeShowRewarded() {
    _isShowRewardedAd = false;

    _rewardedTimer?.cancel();
    _rewardedTimer = Timer(Duration(seconds: _adMob.rewarded_ad_offset_time), () {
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

  void showInterstitialAd({InterstitialCallback callback}) async {
    if (_interstitialCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    _interstitialCallback = callback;
    if (await _interstitialReady()) {
      umengEventLocale(name: "showInterstitial_success", map: {'adPosition': _interstitialCallback?.adPosition});
      FlutterQxplayPlugin.showInterstitial();
    } else {
      umengEventLocale(name: "showInterstitial_fail", map: {'fail_status': await _getInterstitialNoAdType(), 'adPosition': _interstitialCallback?.adPosition});
      _noInterstitialAd();
    }
  }

  void showRewardedAd({RewardedCallback callback}) async {
    if (_rewardedCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    AdjustHelper.adjustTrackEvent(AdjustHelper.reawrd_num);
    umengEvent(name: "showRewarded_all", map: {'adPosition': _rewardedCallback?.adPosition});

    _rewardedCallback = callback;
    if (await _rewardedReady()) {
      umengEventLocale(name: "showRewarded_success", map: {'adPosition': _rewardedCallback?.adPosition});
      _rewardedCallback?.onShowSuccess?.call("video");
      FlutterQxplayPlugin.showVideo();
    } else {
      umengEventLocale(name: "showRewarded_fail", map: {"fail_status": await _getRewardedNoAdType(), 'adPosition': _rewardedCallback?.adPosition});
      AdjustHelper.adjustTrackEvent(AdjustHelper.show_reward_fail);

      _noRewardedAd();
    }
  }

  void _rewardedSuccess() {
    _rewardedCallback?.onNext?.call();
    _rewardedCallback = null;

    //获取奖励的时候，也重置插屏的倒计时
    _delayChangeShowInterstitial();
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

    _delayChangeShowInterstitial();
  }

  // 插屏 > 内推
  void showInterstitialComposeAd({InterstitialCallback callback}) async {
    if (_interstitialCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    _interstitialCallback = callback;
    if (await _interstitialReady()) {
      //显示插屏
      umengEventLocale(name: "showInterstitial_success", map: {'adPosition': _interstitialCallback?.adPosition});
      umengEventLocale(name: "showInterstitial_compose_success", map: {'type': 'interstitial', 'adPosition': _interstitialCallback?.adPosition});
      FlutterQxplayPlugin.showInterstitial();
    } else {
      umengEventLocale(name: "showInterstitial_fail", map: {'fail_status': await _getInterstitialNoAdType(), 'adPosition': _interstitialCallback?.adPosition});

      if (await _interstitialInternalReady()) {
        //显示内推
        var adDetailLocal = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
        if (adDetailLocal != null) {
          umengEventLocale(name: "showInterstitial_compose_success", map: {'type': 'internal', 'adPosition': _interstitialCallback?.adPosition});
          await PageConfig.instance.startInternalAdPage(_model.context, adDetailLocal: adDetailLocal);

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
  void showRewardedComposeAd({RewardedCallback callback}) async {
    if (_rewardedCallback != null) {
      callback?.onRepeat?.call();
      return;
    }

    _rewardedCallback = callback;

    AdjustHelper.adjustTrackEvent(AdjustHelper.reawrd_num);
    umengEvent(name: "showRewarded_all", map: {'adPosition': _rewardedCallback?.adPosition});
    _rewardedCallback?.onShowReward?.call();

    if (await _rewardedReady()) {
      //显示激励广告
      umengEventLocale(name: "showRewarded_success", map: {'adPosition': _rewardedCallback?.adPosition});
      umengEventLocale(name: "showRewarded_compose_success", map: {'type': 'video', 'adPosition': _rewardedCallback?.adPosition});
      _rewardedCallback?.onShowSuccess?.call("video");
      FlutterQxplayPlugin.showVideo();
    } else {
      umengEventLocale(name: "showRewarded_fail", map: {"fail_status": await _getRewardedNoAdType(), 'adPosition': _rewardedCallback?.adPosition});
      AdjustHelper.adjustTrackEvent(AdjustHelper.show_reward_fail);

      if (await _rewardedInterstitialReady()) {
        //显示插屏
        umengEventLocale(name: "showRewarded_compose_success", map: {'type': 'interstitial', 'adPosition': _rewardedCallback?.adPosition});
        _rewardedCallback?.onShowSuccess?.call("interstitial");
        FlutterQxplayPlugin.showInterstitial();
      } else if (await _rewardedInternalReady()) {
        //显示内推
        var adDetailLocal = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
        if (adDetailLocal != null) {
          umengEventLocale(name: "showRewarded_compose_success", map: {'type': 'internal', 'adPosition': _rewardedCallback?.adPosition});
          _rewardedCallback?.onShowSuccess?.call("internal");
          await PageConfig.instance.startInternalAdPage(_model.context, adDetailLocal: adDetailLocal, seconds: 10);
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
      umengEventLocale(name: "showBanner_success");

      _model.bannerHeight = await FlutterQxplayPlugin.getAdmobBannerHeight();
      _model.refresh();

      FlutterQxplayPlugin.showBanner();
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
      FlutterQxplayPlugin.hideBanner();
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

  Future<bool> _bannerReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob.show_banner && !_isRemoveAd && _isShowAd && await FlutterQxplayPlugin.hasBanner() && _allowDisplayBanner && !_isShowBanner;

  Future<bool> _interstitialReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob.show_insert_ad && _isShowInterstitialAd && !_isRemoveAd && _isShowAd && await FlutterQxplayPlugin.hasInterstitial();

  Future<bool> _rewardedReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob.show_rewarded_ad && _isShowRewardedAd && !(_isRemoveAd && _isRemoveRewarded) && _isShowAd && await FlutterQxplayPlugin.hasVideo();

  //激励里面的插屏
  Future<bool> _rewardedInterstitialReady() async =>
      _adMob != null && !_model.isVersionNameBlockAd && _adMob.show_rewarded_ad && _isShowRewardedAd && !(_isRemoveAd && _isRemoveRewarded) && _isShowAd && await FlutterQxplayPlugin.hasInterstitial();

  //激励里面的内推
  Future<bool> _rewardedInternalReady() async =>
      _adMob != null &&
      !_model.isVersionNameBlockAd &&
      _adMob.show_rewarded_ad &&
      _isShowRewardedAd &&
      _isShowRewardedAdInternal &&
      !(_isRemoveAd && _isRemoveRewarded) &&
      _isShowAd &&
      (await Connectivity().checkConnectivity() != ConnectivityResult.none) &&
      await AdManager.instance.isShowAd(isCheckCount: false, isCheckOffsetTime: false);

  Future<bool> _rewardedComposeReady() async => await _rewardedReady() || await _rewardedInterstitialReady() || await _rewardedInternalReady();

  //插屏里面的内推
  Future<bool> _interstitialInternalReady() async =>
      _adMob != null &&
      !_model.isVersionNameBlockAd &&
      _adMob.show_insert_ad &&
      _isShowInterstitialAd &&
      !_isRemoveAd &&
      _isShowAd &&
      (await Connectivity().checkConnectivity() != ConnectivityResult.none) &&
      await AdManager.instance.isShowAd(isCheckCount: false, isCheckOffsetTime: false);

  Future<bool> _interstitialComposeReady() async => await _interstitialReady() || await _interstitialInternalReady();

  Future<String> _getRewardedNoAdType() async {
    if (_adMob == null) {
      //没有获取到admob表
      return 'firebase_no_data';
    } else if (_model.isVersionNameBlockAd) {
      //admob表屏蔽了当前版本的广告
      return 'firebase_block_ad_version';
    } else if (!_adMob.show_rewarded_ad) {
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
    } else if (!await FlutterQxplayPlugin.hasVideo()) {
      //qxplay没有填充
      return 'qxplay_no_ad';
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
    } else if (!_adMob.show_insert_ad) {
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
    } else if (!await FlutterQxplayPlugin.hasInterstitial()) {
      //qxplay没有填充
      return 'qxplay_no_ad';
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
    } else if (!_adMob.show_banner) {
      //admob表关闭了banner广告
      return 'firebase_close_banner_ad';
    } else if (_isRemoveAd) {
      //购买了去广告
      return 'remove_ad';
    } else if (!_isShowAd) {
      //测试版关闭了广告
      return 'dev_test_close_ad';
    } else if (!await FlutterQxplayPlugin.hasBanner()) {
      //qxplay没有填充
      return 'qxplay_no_ad';
    } else if(_isShowBanner){
      return 'already_show';
    }

    return 'unknown';
  }
}

typedef OnShowSuccess = void Function(String type);

class RewardedCallback {
  String adPosition;

  VoidCallback onNext;
  VoidCallback onCancel;
  VoidCallback onNoAd;
  VoidCallback onRepeat;
  VoidCallback onShowReward;
  OnShowSuccess onShowSuccess;

  RewardedCallback(this.adPosition, {this.onNext, this.onCancel, this.onNoAd, this.onRepeat, this.onShowReward, this.onShowSuccess});
}

class InterstitialCallback {
  String adPosition;

  VoidCallback onNoAd;
  VoidCallback onNext;
  VoidCallback onRepeat;

  InterstitialCallback(this.adPosition, {this.onNoAd, this.onNext, this.onRepeat});
}
