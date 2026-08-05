import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';


extension BannerAdEcpmExtension on BannerAd {
  static int _ECPM =0;
  void SetECPM(int newECPM) {
    if (newECPM >= 0) {
      _ECPM = newECPM;
    }
  }
  int GetECPM( ) {
    return _ECPM;
  }

// // static int _ECPM =0;
// void SetECPM(String key,int newECPM) async{
//   if (newECPM >= 0) {
//
//     var sp = await SpUtil.instance;
//     // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
//     // RewardedAdCount++;
//     sp.putInt(key+"-banner", newECPM);
//
//     // _ECPM = newECPM;
//   }
// }
//
// Future<int> GetECPM(String key) async{
//   var sp = await SpUtil.instance;
//   var v = sp.getInt(key+"-banner") ?? 0;
//
//   return v;
//   // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
//   //  return _ECPM;
// }
//
// void ClearCPM() async{
//
//     var sp = await SpUtil.instance;
//
//     sp.clear();
//   }
}

extension InterstitialAdEcpmExtension on InterstitialAd {
  // void SetECPM(String key,int newECPM) async{
  //   if (newECPM >= 0) {
  //
  //     var sp = await SpUtil.instance;
  //     // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
  //     // RewardedAdCount++;
  //     sp.putInt(key+"-Interstitial", newECPM);
  //
  //     // _ECPM = newECPM;
  //   }
  // }
  //
  // Future<int> GetECPM(String key) async{
  //   var sp = await SpUtil.instance;
  //   var v = sp.getInt(key+"-Interstitial") ?? 0;
  //
  //   return v;
  //   // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
  //   //  return _ECPM;
  // }


  static int _ECPM =0;
  void SetECPM(int newECPM) {
    if (newECPM >= 0) {
      _ECPM = newECPM;
    }
  }
  int GetECPM() {
    return _ECPM;
  }
}
extension RewardedAdEcpmExtension on RewardedAd {
  // void SetECPM(String key,int newECPM) async{
  //   if (newECPM >= 0) {
  //
  //     var sp = await SpUtil.instance;
  //     // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
  //     // RewardedAdCount++;
  //     sp.putInt(key+"-Rewarded", newECPM);
  //     // _ECPM = newECPM;
  //   }
  // }
  //
  // Future<int> GetECPM(String key) async{
  //   var sp = await SpUtil.instance;
  //   var v = sp.getInt(key+"-Rewarded") ?? 0;
  //
  //   return v;
  //   // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
  //   //  return _ECPM;
  // }

  static int _ECPM =0;
  void SetECPM(int newECPM) {
    if (newECPM >= 0) {
      _ECPM = newECPM;
    }
  }
  int GetECPM() {
    return _ECPM;
  }
}

class AdMobAdManager implements IAdManager {
  /// banner
  List<String> adUnitIdBannerList = Platform.isIOS
  ? [
        'ca-app-pub-6002734629252184/3800488210',
        'ca-app-pub-6002734629252184/6729903882',
        'ca-app-pub-6002734629252184/2040191129',
  ]: [
        'ca-app-pub-6002734629252184/9466047748',
        'ca-app-pub-6002734629252184/3977917349',
        'ca-app-pub-6002734629252184/3748024469',
  ];

  /// 插屏
  List<String> adUnitIdInterstitialList = Platform.isIOS
  ? [
        'ca-app-pub-6002734629252184/9404809314',
        'ca-app-pub-6002734629252184/3992059903',
        'ca-app-pub-6002734629252184/9727109455',
  ]: [
        'ca-app-pub-6002734629252184/3546866029',
        'ca-app-pub-6002734629252184/7131528446',
        'ca-app-pub-6002734629252184/2434942793',
  ];

  /// 激励
  List<String> adUnitIdRewardedList = Platform.isIOS
  ? [
        'ca-app-pub-6002734629252184/9288856646',
        'ca-app-pub-6002734629252184/4046485862',
        'ca-app-pub-6002734629252184/2080747241',
  ]: [
        'ca-app-pub-6002734629252184/3192283432',
        'ca-app-pub-6002734629252184/4505365105',
        'ca-app-pub-6002734629252184/9259920182',
  ];

  BuildContext context;

late   AdManagerCallback _callback;

late   Map<String, BannerAd?> _bannerAdMap;

late   Map<String, InterstitialAd?> _interstitialAdMap;

late   Map<String, RewardedAd?> _rewardedAdMap;

late   Map<String, Timer?> _bannerDelayLoadTimerMap;

late   Map<String, Timer?> _interstitialDelayLoadTimerMap;

late   Map<String, Timer?> _rewardedDelayLoadTimerMap;

  /// 广告加载失败 延时5s后重新加载
  Duration _failedDelayLoadDuration = Duration(seconds: 5);

late   OverlayEntry? _bannerOverlayEntry;

  /// 当前显示的bannerAd的id
  String? _curShowBannerAdId;

  AdMobAdManager(this.context);

  @override
  void init(AdManagerCallback callback) async {
    _callback = callback;

    _interstitialAdMap = {};
    _interstitialDelayLoadTimerMap = {};
    _rewardedAdMap = {};
    _rewardedDelayLoadTimerMap = {};
    _bannerAdMap = {};
    _bannerDelayLoadTimerMap = {};

    // 获取远程配置的广告单元id
    // await _getRemoteConfig();

    MobileAds.instance.initialize().then((value) {
      /// 初始化完成
      adUnitIdInterstitialList.forEach((id) {
        _interstitialAdMap.putIfAbsent(id, () => null);
        _interstitialDelayLoadTimerMap.putIfAbsent(id, () => null);
        _loadInterstitial(id);
      });

      adUnitIdRewardedList.forEach((id) {
        _rewardedAdMap.putIfAbsent(id, () => null);
        _rewardedDelayLoadTimerMap.putIfAbsent(id, () => null);
        _loadRewardedAd(id);
      });

      adUnitIdBannerList.forEach((id) {
        _bannerAdMap.putIfAbsent(id, () => null);
        _bannerDelayLoadTimerMap.putIfAbsent(id, () => null);
        _loadBanner(id);
      });
    });
  }

  /// 获取远程配置的广告单元
  // Future _getRemoteConfig() async {
  //   await RemoteConfig.instance.fetch();
  //   var admobConfig = RemoteConfig.instance.getString('admob_config_v1');
  //   log('远程配置  admob_config_v1: $admobConfig');
  //   if (admobConfig != null && admobConfig.isNotEmpty) {
  //     try {
  //       var platform = Platform.isAndroid ? 'android' : 'ios';
  //       var map = jsonDecode(admobConfig);
  //       var config = map[platform];
  //
  //       if (config['banner'] != null && config['banner'] is List && config['banner'].length > 0) {
  //         log('使用远程配置的Banner广告单元id');
  //         adUnitIdBannerList = config['banner'];
  //       }
  //       if (config['interstitial'] != null && config['interstitial'] is List && config['interstitial'].length > 0) {
  //         log('使用远程配置的Interstitial广告单元id');
  //         adUnitIdInterstitialList = config['interstitial'];
  //       }
  //       if (config['rewarded'] != null && config['rewarded'] is List && config['rewarded'].length > 0) {
  //         log('使用远程配置的Rewarded广告单元id');
  //         adUnitIdRewardedList = config['rewarded'];
  //       }
  //       if (config['failedDelayLoad'] != null && config['failedDelayLoad'] is int && int.parse(config['failedDelayLoad']) >= 0) {
  //         log('使用远程配置的failedDelayLoad: ');
  //         _failedDelayLoadDuration = Duration(seconds: int.parse(config['failedDelayLoad']));
  //       }
  //     } catch (e) {
  //       log('json解析错误 $e');
  //     }
  //   }
  //
  //   log('最终 广告单元id Banner: $adUnitIdBannerList');
  //   log('最终 广告单元id Interstitial: $adUnitIdInterstitialList');
  //   log('最终 广告单元id Rewarded: $adUnitIdRewardedList');
  //   log('最终 广告加载失败延时x秒重新加载 failedDelayLoad: $_failedDelayLoadDuration');
  // }

  void _loadBanner(String id) async {
    log('_loadBanner $id');
    if (id == null) return;

    var size = await AdSize.getAnchoredAdaptiveBannerAdSize(
      Orientation.portrait,
      MediaQuery.of(context).size.width.truncate(),
    );

    if (size == null) {
      log('Unable to get height of anchored banner.');
      return;
    }

    BannerAd banner = BannerAd(
      size: size,
      adUnitId: id,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          log('BannerAd onAdLoaded $id: $ad');
          _bannerAdMap[id] = ad as BannerAd;
          _callback?.onLoadSucceeded(AdMobLogic.AD_TYPE_BANNER);

          /// 当前banner已经展示了 去判断优先级 是否需要更换
          if (_curShowBannerAdId != null) showBanner();
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          log('BannerAd onAdFailedToLoad $id: $ad; $error');
          ad.dispose();

          /// 延时一会儿再次加载
          _bannerDelayLoadTimerMap[id]?.cancel();
          _bannerDelayLoadTimerMap[id] = Timer(_failedDelayLoadDuration, () => _loadBanner(id));
        },
        onAdOpened: (ad) {
          log('BannerAd onAdOpened $id: $ad');
        },
        onAdClosed: (ad) {
          log('BannerAd onAdClosed $id: $ad');
          _callback?.onClosed(AdMobLogic.AD_TYPE_BANNER);
        },
        onAdImpression: (ad) {
          log('BannerAd onAdImpression $id: $ad');
        },
        onPaidEvent: (ad,valueMicros,precision,currencyCode) async{
          // _bannerAdEcpm[id] = valueMicros.toInt();
          _bannerAdMap[id]!.SetECPM(valueMicros.toInt());
          // _bannerAdMap[id].SetECPM(id,valueMicros.toInt());

          // var sp = await SpUtil.instance;
          //
          // var BannerAdCount = sp.getInt(SharedPreferencesKeys.BannerAdCount) ?? 0;
          // BannerAdCount++;
          // sp.putInt(SharedPreferencesKeys.BannerAdCount, BannerAdCount);
          //
          // var BannerAdEcpmTotal = sp.getInt(SharedPreferencesKeys.BannerAdEcpm) ?? 0;
          // BannerAdEcpmTotal = BannerAdEcpmTotal + valueMicros.toInt() ;
          // sp.putInt(SharedPreferencesKeys.BannerAdEcpm, BannerAdEcpmTotal);

          //bannerAdEcpm = valueMicros.toInt();
          //
          // var sp = await SpUtil.instance;
          //
          // var AdCompleteCount = sp.getInt(SharedPreferencesKeys.b) ?? 0;
          // AdCompleteCount++;
          // sp.putInt(SharedPreferencesKeys.AdCompleteCount, AdCompleteCount);
          //
          // var adCompleteEcpmTotal = sp.getDouble(SharedPreferencesKeys.AdCompleteEcpmTotal) ?? 0;
          // adCompleteEcpmTotal = adCompleteEcpmTotal + valueMicros ;
          // sp.putDouble(SharedPreferencesKeys.AdCompleteEcpmTotal, adCompleteEcpmTotal);

          log('BannerAd onPaidEvent ad: $ad  valueMicros: $valueMicros  precision: $precision  currencyCode: $currencyCode');
        },
      ),
      request: AdRequest(),
    );

    banner.load();
  }

  void _loadInterstitial(String id) {
    log('_loadInterstitial $id');
    if (id == null) return;

    InterstitialAd.load(
      adUnitId: id,
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          log('InterstitialAd onAdLoaded $id: $ad');
          _interstitialAdMap[id] = ad;
          _callback?.onLoadSucceeded(AdMobLogic.AD_TYPE_INTERSTITIAL);


          ad.onPaidEvent = (ad,valueMicros,precision,currencyCode)async {

            // _interstitialAdEcpm = valueMicros.toInt();
            //_interstitialAdEcpm[id] = valueMicros.toInt();
            _interstitialAdMap[id]!.SetECPM(valueMicros.toInt());
            // _interstitialAdMap[id].SetECPM(id,valueMicros.toInt());

            // var sp = await SpUtil.instance;
            //
            // var InterstitialAdCount = sp.getInt(SharedPreferencesKeys.InterstitialAdCount) ?? 0;
            // InterstitialAdCount++;
            // sp.putInt(SharedPreferencesKeys.InterstitialAdCount, InterstitialAdCount);
            //
            // var InterstitialAdEcpmTotal = sp.getInt(SharedPreferencesKeys.InterstitialAdEcpm) ?? 0;
            // InterstitialAdEcpmTotal = InterstitialAdEcpmTotal + valueMicros.toInt() ;
            // sp.putInt(SharedPreferencesKeys.InterstitialAdEcpm, InterstitialAdEcpmTotal);

            // Do something with the event, such as log it or update the UI.
            log('InterstitialAd onAdLoaded onPaidEvent ad: $ad  valueMicros: $valueMicros  precision: $precision  currencyCode: $currencyCode');
          };
          },
        onAdFailedToLoad: (error) {
          log('InterstitialAd onAdFailedToLoad $id: $error');
          _interstitialAdMap[id] = null;

          /// 延时一会儿再次加载
          _interstitialDelayLoadTimerMap[id]?.cancel();
          _interstitialDelayLoadTimerMap[id] = Timer(
            _failedDelayLoadDuration,
                () => _loadInterstitial(id),
          );
        },
      ),
    );
  }

  void _loadRewardedAd(String id) {
    log('_loadRewardedAd $id');
    if (id == null) return;

    RewardedAd.load(
      adUnitId: id,
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          log('RewardedAd onAdLoaded $id: $ad');
          _rewardedAdMap[id] = ad;

          ad.onPaidEvent = (ad,valueMicros,precision,currencyCode) async {
            // _rewardedAdEcpm = valueMicros.toInt();
            // _rewardedAdEcpm[id] = valueMicros.toInt();
            _rewardedAdMap[id]!.SetECPM(valueMicros.toInt());
            // _rewardedAdMap[id].SetECPM(id,valueMicros.toInt());

            // var sp = await SpUtil.instance;
            // var RewardedAdCount = sp.getInt(SharedPreferencesKeys.RewardedAdCount) ?? 0;
            // RewardedAdCount++;
            // sp.putInt(SharedPreferencesKeys.RewardedAdCount, RewardedAdCount);
            //
            // var RewardedAdEcpmTotal = sp.getInt(SharedPreferencesKeys.RewardedAdEcpm) ?? 0;
            // RewardedAdEcpmTotal = RewardedAdEcpmTotal + valueMicros.toInt() ;
            // sp.putInt(SharedPreferencesKeys.RewardedAdEcpm, RewardedAdEcpmTotal);

            // Do something with the event, such as log it or update the UI.
            log('RewardedAd onAdLoaded onPaidEvent ad: $ad  valueMicros: $valueMicros  precision: $precision  currencyCode: $currencyCode');
          };

          _callback?.onLoadSucceeded(AdMobLogic.AD_TYPE_VIDEO);
        },
        onAdFailedToLoad: (error) {
          log('RewardedAd failed to load $id: $error');
          _rewardedAdMap[id] = null;

          /// 延时一会儿再次加载
          _rewardedDelayLoadTimerMap[id]?.cancel();
          _rewardedDelayLoadTimerMap[id] = Timer(
            _failedDelayLoadDuration,
                () => _loadRewardedAd(id),
          );
        },
      ),
    );
  }

  void _setInterstitialCallback(InterstitialAd interstitialAd) {
    var id = interstitialAd.adUnitId;
    interstitialAd.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        log('InterstitialAd FullScreenContentCallback onAdShowedFullScreenContent $id: $ad');
        _callback?.onShow(AdMobLogic.AD_TYPE_INTERSTITIAL, ad.responseInfo?.mediationAdapterClassName ?? '', ad.adUnitId);


        // Future.delayed(Duration(seconds: 2), () async{
        var ecpm = ad.GetECPM();
        log('展示Interstitial成功 $id ecpm $ecpm');

        _callback?.onCallEcpm(AdMobLogic.AD_TYPE_INTERSTITIAL, ad.responseInfo?.mediationAdapterClassName ?? '', ad.adUnitId,ecpm);
        // });

      },
      onAdDismissedFullScreenContent: (ad) {
        log('InterstitialAd FullScreenContentCallback onAdDismissedFullScreenContent $id: $ad');
        ad.dispose();
        _callback?.onClosed(AdMobLogic.AD_TYPE_INTERSTITIAL);

        _loadInterstitial(id);
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        log('InterstitialAd FullScreenContentCallback onAdFailedToShowFullScreenContent $id: $ad; $error');
        ad.dispose();
        _callback?.onShowError(AdMobLogic.AD_TYPE_INTERSTITIAL);

        _loadInterstitial(id);
      },
      onAdImpression: (ad) {
        log('InterstitialAd FullScreenContentCallback onAdImpression $id: $ad');
      },
    );
  }

  void _setRewardedCallback(RewardedAd rewardedAd) {
    var id = rewardedAd.adUnitId;
    rewardedAd.fullScreenContentCallback = FullScreenContentCallback(
      onAdShowedFullScreenContent: (ad) {
        log('RewardedAd FullScreenContentCallback onAdShowedFullScreenContent $id: $ad');
        _callback?.onShow(AdMobLogic.AD_TYPE_VIDEO, ad.responseInfo?.mediationAdapterClassName ?? '', ad.adUnitId);
      },
      onAdDismissedFullScreenContent: (ad) {
        log('RewardedAd FullScreenContentCallback onAdDismissedFullScreenContent $id: $ad');
        ad.dispose();
        _callback?.onClosed(AdMobLogic.AD_TYPE_VIDEO);

        _loadRewardedAd(id);
      },
      onAdFailedToShowFullScreenContent: (ad, error) {
        log('RewardedAd FullScreenContentCallback onAdFailedToShowFullScreenContent $id: $ad; $error');
        ad.dispose();
        _callback?.onShowError(AdMobLogic.AD_TYPE_VIDEO);

        _loadRewardedAd(id);
      },
      onAdImpression: (ad) {
        log('RewardedAd FullScreenContentCallback onAdImpression $id: $ad');
      },
    );
  }

  @override
  Future<bool> isReadyBanner() async {
    for (BannerAd? bannerAd in _bannerAdMap.values) {
      if (bannerAd != null) {
        return true;
      }
    }

    return false;
  }

  @override
  Future<bool> isReadyInterstitial() async {
    for (InterstitialAd? interstitialAd in _interstitialAdMap.values) {
      if (interstitialAd != null) {
        return true;
      }
    }

    return false;
  }

  @override
  Future<bool> isReadyRewarded() async {
    for (RewardedAd? rewardedAd in _rewardedAdMap.values) {
      if (rewardedAd != null) {
        return true;
      }
    }

    return false;
  }

  @override
  void showBanner() async {
    log('showBanner');
    if (!await isReadyBanner()) {
      log('showBanner await isReadyBanner() == false');
      return;
    }

    for (String id in _bannerAdMap.keys) {
      if (_curShowBannerAdId != null && id == _curShowBannerAdId) {
        // 从前往后 自己后面的就不用判断了
        return;
      } else if (_bannerAdMap[id] != null) {
        /// 先移除上一个
        if (_curShowBannerAdId != null) {
          log('移除之前已展示的Banner $_curShowBannerAdId');
          _bannerOverlayEntry?.remove();
          _bannerOverlayEntry = null;
          _bannerAdMap[_curShowBannerAdId]?.dispose();
          _bannerAdMap[_curShowBannerAdId!] = null;
          _loadBanner(_curShowBannerAdId!);
          _curShowBannerAdId = null;
        }

        /// 用overlay的方式显示Banner
        _bannerOverlayEntry?.remove();
        _bannerOverlayEntry = _bannerOverlay(_bannerAdMap[id]!);
        Overlay.of(context).insert(_bannerOverlayEntry!);

        _curShowBannerAdId = id;

        log('展示Banner成功：$id');
        _callback?.onShow(AdMobLogic.AD_TYPE_BANNER, _bannerAdMap[id]?.responseInfo?.mediationAdapterClassName ?? '', _bannerAdMap[id]!.adUnitId);


        Future.delayed(Duration(seconds: 2), () async{
          print('onCallEcpm _bannerAdMap 执行一次任务');
          int ecpm = _bannerAdMap[id]!.GetECPM();
          // Future<int> ecpm = _bannerAdMap[id].GetECPM(id);

          // 这里放置您要执行的代码
          _callback?.onCallEcpm(AdMobLogic.AD_TYPE_BANNER, _bannerAdMap[id]?.responseInfo?.mediationAdapterClassName ?? '', _bannerAdMap[id]!.adUnitId, ecpm);
        });

        return;
      }
    }
  }

  /// banner + 黑底
  OverlayEntry _bannerOverlay(BannerAd bannerAd) {
    return OverlayEntry(
      builder: (context) => Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: bannerAd.size.height + MediaQuery.of(context).padding.bottom,
          color: Colors.black,
          alignment: Alignment.topCenter,
          child: AdWidget(ad: bannerAd),
        ),
      ),
    );
  }

  @override
  void showInterstitial() async {
    if (!await isReadyInterstitial()) {
      log('showInterstitial await isReadyInterstitial() == false');
      return;
    }

    for (String id in _interstitialAdMap.keys) {
      if (_interstitialAdMap[id] != null) {
        _setInterstitialCallback(_interstitialAdMap[id]!);
        _interstitialAdMap[id]?.show();
        _interstitialAdMap[id] = null;
        log('展示Interstitial成功：$id');
        return;
      }
    }
  }

  @override
  void showRewarded() async {
    if (!await isReadyRewarded()) {
      log('showRewarded await isReadyRewarded() == false');
      return;
    }

    for (String id in _rewardedAdMap.keys) {
      if (_rewardedAdMap[id] != null) {
        _setRewardedCallback(_rewardedAdMap[id]!);
        _rewardedAdMap[id]?.show(onUserEarnedReward: (ad, rewardItem) {
          // 激励视频获得奖励
          _callback?.onRewarded(AdMobLogic.AD_TYPE_VIDEO);

          // var ecpm = await _rewardedAdMap[id].GetECPM(id);
          var ecpm = _rewardedAdMap[id]!.GetECPM();
          _callback?.onCallEcpm(AdMobLogic.AD_TYPE_VIDEO,
              ad.responseInfo?.mediationAdapterClassName ?? '', ad.adUnitId, ecpm);
          log('展示Rewarded成功：$id ecpm $ecpm ');

        });
        _rewardedAdMap[id] = null;
        log('展示Rewarded成功：$id');
        return;
      }
    }
  }

  @override
  Future<int> getBannerHeight() async {
    for (String id in _bannerAdMap.keys) {
      if (_bannerAdMap[id] != null){
        return _bannerAdMap[id]!.size.height;
      }
    }

    return 0;
  }

  @override
  void hideBanner() {
    _bannerAdMap[_curShowBannerAdId]?.dispose();
    _bannerAdMap[_curShowBannerAdId!] = null;
    _bannerOverlayEntry?.remove();
    _bannerOverlayEntry = null;
    if (_curShowBannerAdId != null) _loadBanner(_curShowBannerAdId!);
    _curShowBannerAdId = null;

    _callback?.onClosed(AdMobLogic.AD_TYPE_BANNER);
  }

  @override
  void dispose() {
    _bannerAdMap?.forEach((key, value) {
      value?.dispose();
    });
    _interstitialAdMap?.forEach((key, value) {
      value?.dispose();
    });
    _rewardedAdMap.forEach((key, value) {
      value?.dispose();
    });

    _bannerDelayLoadTimerMap?.forEach((key, value) {
      value?.cancel();
    });
    _interstitialDelayLoadTimerMap?.forEach((key, value) {
      value?.cancel();
    });
    _rewardedDelayLoadTimerMap?.forEach((key, value) {
      value?.cancel();
    });
  }

  void log(String log) {
    debugPrint('[AdMobAdManager] $log');
  }
}
