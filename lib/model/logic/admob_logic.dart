import 'dart:async';
import 'dart:io';
import 'package:bestBrain/model/provider/show_interstitial_model.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/bean/admob_bean.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import 'package:flutter_qxplay_plugin/flutter_qxplay_plugin.dart';
import 'package:package_info/package_info.dart';
import 'package:provider/provider.dart';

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

  bool _isRemoveAd = false; //购买去广告 或 vip去广告

  //用于测试时，打开关闭广告；
  bool _isShowAd = true;

  //vip去广告
  bool isVipRemoveAd = false;

  //单独购买的去广告
  bool isPayRemoveAd = false;

  Timer _timer;
  Timer _interstitialTimer;
  Timer _rewardedTimer;

  //是否已经初始化
  bool _isInit = false;

  Timer _cancelShowInterstitialTimer;

  AdMobLogic(this._model);

  void setConfig({bool isVipRemoveAd = false, bool isPayRemoveAd = false}) {
    this.isVipRemoveAd = isVipRemoveAd;
    this.isPayRemoveAd = isPayRemoveAd;
  }

  Future init() async {
    if (_isInit) {
      debugPrint('admob_logic 不用重复初始化');
      return;
    }
    _isInit = true;

    debugPrint('admob_logic 初始化');

    _initData();
  }

  void _initData() async {
    _updateRemoveAdState();

    var snapshot = await FirebaseFirestore.instance
        .collection('ad')
        .doc(Platform.isIOS ? 'admob_ios' : 'admob')
        .get()
        .catchError((e) => debugPrint('admob error:$e'));

    if (snapshot == null || snapshot.data == null) {
      debugPrint('没有获取到admob 10s后重新获取');
      //如果没有获取到数据 10s后重新获取
      _timer?.cancel();
      _timer = Timer(Duration(seconds: 10), () => _initData());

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


    PackageInfo packageInfo = await PackageInfo.fromPlatform();
    String versionName = packageInfo.version;

    _model.isVersionNameBlockAd = _adMob.block_ad_version_name.contains(versionName);
    _model.refresh();

    //当前版本不显示广告
    if (_model.isVersionNameBlockAd) {
      debugPrint('当前版本不显示广告');
      return;
    }

    debugPrint('去广告:$_isRemoveAd;  去广告同时去掉激励广告:$_isRemoveRewarded');

    //购买了去广告， 并且去广告时也去掉激励广告
    if (_isRemoveAd && _isRemoveRewarded) {
      debugPrint('去广告， 并且去广告时也去掉激励广告');
      return;
    }

    //不显示广告
    if (!_isShowAd) {
      debugPrint('代码中关闭了广告');
      return;
    }

    _init();
  }

  void _init() {
    if (!inProduction) {
      FlutterQxplayPlugin.setDebug(!inProduction);
      FlutterQxplayPlugin.setAdmobTestId('E070B8C94BE8BBA70E89AB62A1DB6D74'); //mi 9
      FlutterQxplayPlugin.setFacebookTestId('46151a1f-6da3-4d85-832b-b0244614e55f'); //mi 9

      // FlutterQxplayPlugin.setAdmobTestId('D38166120DF2219B22CC1082D4BC8E62'); //mi 8
      // FlutterQxplayPlugin.setFacebookTestId('c8d41d44-da29-4ad9-ba6a-8103200a9a9d'); //mi 8
    }

    FlutterQxplayPlugin.init(iosAppKey: _iosAppKey);

    FlutterQxplayPlugin.adListener(
      log: !inProduction,
      onLoadSucceeded: (type, name, id) {
        debugPrint("xushiwei --> onLoadSucceeded --> type= $type name= $name");
        if (type == FlutterQxplayPlugin.TYPE_BANNER && !_isShowBanner) {
          _showBanner();
        }
        _updateState();
      },
      onError: (type,name,id,msg){
        debugPrint("xushiwei --> onError --> type= $type name= $name msg=$msg");
      },
      onShow: (type, name, id) {
        debugPrint("xushiwei --> onShow --> type= $type name= $name");
        if (type == FlutterQxplayPlugin.TYPE_BANNER) {
          _isShowBanner = true;
          AdjustHelper.adjustTrackEvent(AdjustHelper.show_banner_id);
        } else if (type == FlutterQxplayPlugin.TYPE_VIDEO) {
          _isRewardedState = false;
          AdjustHelper.adjustTrackEvent(AdjustHelper.show_reward_id);
        } else if (type == FlutterQxplayPlugin.TYPE_INTERSTITIAL) {
          _cancelShowInterstitialTimer?.cancel();
          _cancelShowInterstitialTimer = null;
          //表示已经显示，此时应该重置计时
          Provider.of<ShowInterstitialModel>(_model.context,listen: false).startTiming(_model.context);
          AdjustHelper.adjustTrackEvent(AdjustHelper.show_interstitial_id);
        }
        AdjustHelper.adShowTrackEvent(type, name, id);
        _updateState();
      },
      onClosed: (type, name, id) {
        debugPrint("xushiwei --> onClosed --> type= $type name= $name");

        if (type == FlutterQxplayPlugin.TYPE_BANNER) {
          // _isShowBanner = false;
        } else if (type == FlutterQxplayPlugin.TYPE_INTERSTITIAL) {
          if (_interstitialCallback?.onNext != null) _interstitialCallback.onNext();
          _interstitialCallback = null;

          _delayChangeShowInterstitial();
        } else if (type == FlutterQxplayPlugin.TYPE_VIDEO) {
          if (_isRewardedState) {
            if (_rewardedCallback?.onNext != null) _rewardedCallback.onNext();
            _rewardedCallback = null;
          }

          _isRewardedState = false;

          if (_rewardedCallback?.onCancel != null) {
            umengEventLocale(name: "showRewarded_fail", map: {"fail_status": "close"});
            _rewardedCallback.onCancel();
          }
          _rewardedCallback = null;

          _delayChangeShowRewarded();
        }

        _updateState();
      },
      onRewarded: (type, name, id) {
        if (type == FlutterQxplayPlugin.TYPE_VIDEO) {
          _isRewardedState = true;
          umengEventLocale(name: "showRewarded_complete");
          AdjustHelper.adjustTrackEvent(AdjustHelper.get_reward_id);
        }

        _updateState();
      },
    );

    if (!_isRemoveAd && _adMob.show_insert_ad) {
      _delayChangeShowInterstitial();
    }

    if (_adMob.show_rewarded_ad && !_isShowRewardedAd) {
      _delayChangeShowRewarded();
    }
  }

  _updateState() {
    _updateBannerState();
    _updateInterstitialState();
    _updateRewardedState();
  }

  //延时间隔时间，改为true
  _delayChangeShowInterstitial() {
    _isShowInterstitialAd = false;

    _interstitialTimer?.cancel();
    _interstitialTimer = Timer(Duration(seconds: _adMob.insert_ad_offset_time), (){
      _isShowInterstitialAd = true;

      _updateInterstitialState();
    });
  }

  //延时间隔时间，改为true
  _delayChangeShowRewarded() {
    _isShowRewardedAd = false;

    _rewardedTimer?.cancel();
    _rewardedTimer = Timer(Duration(seconds: _adMob.rewarded_ad_offset_time), (){
      _isShowRewardedAd = true;

      _updateRewardedState();
    });
  }

  void showInterstitialAd({InterstitialCallback callback}) async {
    if (await _interstitialReady()) {
      umengEventLocale(name: "showInterstitial_success");
      _interstitialCallback = callback;
      FlutterQxplayPlugin.showInterstitial();

      if(Platform.isAndroid){
        _cancelShowInterstitialTimer?.cancel();
        _cancelShowInterstitialTimer = Timer(Duration(milliseconds: 50),(){
          debugPrint("ShowInterstitialModel -->onNoAd");
          FlutterQxplayPlugin.hideInterstitial();
          _interstitialCallback?.onNoAd();
          _interstitialCallback = null;
        });
      }
    } else {
      if (callback?.onNoAd != null) {
        umengEventLocale(name: "showInterstitial_fail");
        callback.onNoAd();
      }
    }
  }

  void showRewardedAd({RewardedCallback callback}) async {
    if (await _rewardedReady()) {
      umengEventLocale(name: "showRewarded_success");
      _rewardedCallback = callback;
      FlutterQxplayPlugin.showVideo();
    } else {
      if (callback?.onNoAd != null) {
        umengEventLocale(name: "showRewarded_fail", map: {"fail_status": "noAd"});
        AdjustHelper.adjustTrackEvent(AdjustHelper.show_reward_fail);
        callback.onNoAd();
      }
    }
  }

  void _showBanner() async {
    if (await _bannerReady()) {
      debugPrint("show banner");
      umengEventLocale(name: "showBanner_success");
      FlutterQxplayPlugin.showBanner();
    } else {
      umengEventLocale(name: "showBanner_fail");
    }
  }

  //支付购买去广告
  Future updatePayRemoveAdState(bool state) async {
    if (isPayRemoveAd == state) return;

    isPayRemoveAd = state;

    _updateAdState();
  }

  //vip去广告的状态
  Future updateVipRemoveAdState(bool state) async {
    debugPrint('admob_logic  updateVipRemoveAdState:$state');
    if (this.isVipRemoveAd == state) return;

    this.isVipRemoveAd = state;

    _updateAdState();
  }

  _updateAdState() async {
    await _updateRemoveAdState();

    if (_isRemoveAd) {
      _isShowBanner = false;
      FlutterQxplayPlugin.hideBanner();
    } else {
      //vip到期
      init();
    }

    _updateBannerState();
    _updateRewardedState();
    _updateInterstitialState();
  }

  Future _updateRemoveAdState() async {
    debugPrint('_updateRemoveAdState  $isVipRemoveAd,  $isPayRemoveAd');

    _isRemoveAd = isVipRemoveAd || isPayRemoveAd;
  }

  void dispose() {
    _timer?.cancel();
    _interstitialTimer?.cancel();
    _rewardedTimer?.cancel();
    _cancelShowInterstitialTimer?.cancel();
  }

  _updateBannerState() async {
    bool state = _isShowBanner;

    if (_model.isBanner == state) return;

    _model.isBanner = state;

    _model.refresh();
  }

  _updateInterstitialState() async {
    bool state = await _interstitialReady();

    if (_model.isInterstitial == state) return;

    _model.isInterstitial = state;

    debugPrint('_updateInterstitialState ${_model.isInterstitial}');

    _model.refresh();
  }

  _updateRewardedState() async {
    bool state = await _rewardedReady();

    if (_model.isRewarded == state) return;

    _model.isRewarded = state;

    debugPrint('_updateRewardedState ${_model.isRewarded}');

    _model.refresh();
  }

  Future<bool> _bannerReady() async =>
      _adMob != null &&
          !_model.isVersionNameBlockAd &&
          _adMob.show_banner &&
          !_isRemoveAd &&
          _isShowAd &&
          await FlutterQxplayPlugin.hasBanner();

  Future<bool> _interstitialReady() async =>
      _adMob != null &&
          !_model.isVersionNameBlockAd &&
          _adMob.show_insert_ad &&
          _isShowInterstitialAd &&
          !_isRemoveAd &&
          _isShowAd &&
          await FlutterQxplayPlugin.hasInterstitial();

  Future<bool> _rewardedReady() async =>
      _adMob != null &&
          !_model.isVersionNameBlockAd &&
          _adMob.show_rewarded_ad &&
          _isShowRewardedAd &&
          !(_isRemoveAd && _isRemoveRewarded) &&
          _isShowAd &&
          await FlutterQxplayPlugin.hasVideo();
}

class RewardedCallback {
  VoidCallback onNext;
  VoidCallback onCancel;
  VoidCallback onNoAd;

  RewardedCallback({this.onNext, this.onCancel, this.onNoAd});
}

class InterstitialCallback {
  VoidCallback onNoAd;
  VoidCallback onNext;

  InterstitialCallback({this.onNoAd, this.onNext});
}
