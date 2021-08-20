import 'dart:async';
import 'dart:io';

import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

final String AD_UNIT_ID_BANNER = Platform.isIOS
    ? 'ca-app-pub-6002734629252184/2040191129'
    : 'ca-app-pub-6002734629252184/3748024469';
final List<String> AD_UNIT_ID_INTERSTITIAL_LIST = Platform.isIOS
    ? ['ca-app-pub-6002734629252184/9727109455']
    : ['ca-app-pub-6002734629252184/2434942793'];
final List<String> AD_UNIT_ID_REWARDED_LIST = Platform.isIOS
    ? ['ca-app-pub-6002734629252184/2080747241']
    : ['ca-app-pub-6002734629252184/9259920182'];

class AdMobAdManager implements IAdManager {
  BuildContext context;

  AdManagerCallback _callback;

  BannerAd _bannerAd;

  Map<String, InterstitialAd> _interstitialAdMap;

  Map<String, RewardedAd> _rewardedAdMap;

  Timer _bannerDelayLoadTimer;

  Map<String, Timer> _interstitialDelayLoadTimerMap;

  Map<String, Timer> _rewardedDelayLoadTimerMap;

  /// 广告加载失败 延时5s后重新加载
  Duration _delayLoadDuration = Duration(seconds: 5);

  OverlayEntry _bannerOverlayEntry;

  AdMobAdManager(this.context);

  @override
  void init(AdManagerCallback callback) async {
    _callback = callback;

    await MobileAds.instance.initialize();

    _interstitialAdMap = {};
    _interstitialDelayLoadTimerMap = {};
    AD_UNIT_ID_INTERSTITIAL_LIST.forEach((id) {
      _interstitialAdMap.putIfAbsent(id, () => null);
      _interstitialDelayLoadTimerMap.putIfAbsent(id, () => null);
      _loadInterstitial(id);
    });

    _rewardedAdMap = {};
    _rewardedDelayLoadTimerMap = {};
    AD_UNIT_ID_REWARDED_LIST.forEach((id) {
      _rewardedAdMap.putIfAbsent(id, () => null);
      _rewardedDelayLoadTimerMap.putIfAbsent(id, () => null);
      _loadRewardedAd(id);
    });

    _loadBanner();
  }

  void _loadBanner() async {
    log('_loadBanner');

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
      adUnitId: AD_UNIT_ID_BANNER,
      listener: BannerAdListener(
        onAdLoaded: (ad) {
          log('BannerAd onAdLoaded: $ad');
          _bannerAd = ad;
          _callback?.onLoadSucceeded(AdMobLogic.AD_TYPE_BANNER);
        },
        onAdFailedToLoad: (Ad ad, LoadAdError error) {
          log('BannerAd onAdFailedToLoad: $ad; $error');
          ad.dispose();

          /// 延时一会儿再次加载
          _bannerDelayLoadTimer?.cancel();
          _bannerDelayLoadTimer = Timer(_delayLoadDuration, _loadBanner);
        },
        onAdOpened: (ad) {
          log('BannerAd onAdOpened: $ad');
        },
        onAdClosed: (ad) {
          log('BannerAd onAdClosed: $ad');
          _callback?.onClosed(AdMobLogic.AD_TYPE_BANNER);
        },
        onAdImpression: (ad) {
          log('BannerAd onAdImpression: $ad');
        },
      ),
      request: AdRequest(),
    );

    banner.load();
  }

  void _loadInterstitial(String id) {
    log('_loadInterstitial $id');

    InterstitialAd.load(
      adUnitId: id,
      request: AdRequest(),
      adLoadCallback: InterstitialAdLoadCallback(
        onAdLoaded: (ad) {
          log('InterstitialAd onAdLoaded $id: $ad');
          _interstitialAdMap[id] = ad;
          _callback?.onLoadSucceeded(AdMobLogic.AD_TYPE_INTERSTITIAL);
        },
        onAdFailedToLoad: (error) {
          log('InterstitialAd onAdFailedToLoad $id: $error');
          _interstitialAdMap[id] = null;

          /// 延时一会儿再次加载
          _interstitialDelayLoadTimerMap[id]?.cancel();
          _interstitialDelayLoadTimerMap[id] = Timer(
            _delayLoadDuration,
            () => _loadInterstitial(id),
          );
        },
      ),
    );
  }

  void _loadRewardedAd(String id) {
    log('_loadRewardedAd $id');

    RewardedAd.load(
      adUnitId: id,
      request: AdRequest(),
      rewardedAdLoadCallback: RewardedAdLoadCallback(
        onAdLoaded: (ad) {
          log('RewardedAd onAdLoaded $id: $ad');
          _rewardedAdMap[id] = ad;
          _callback?.onLoadSucceeded(AdMobLogic.AD_TYPE_VIDEO);
        },
        onAdFailedToLoad: (error) {
          log('RewardedAd failed to load $id: $error');
          _rewardedAdMap[id] = null;

          /// 延时一会儿再次加载
          _rewardedDelayLoadTimerMap[id]?.cancel();
          _rewardedDelayLoadTimerMap[id] = Timer(
            _delayLoadDuration,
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
        _callback?.onShow(AdMobLogic.AD_TYPE_INTERSTITIAL, ad.responseInfo.mediationAdapterClassName, ad.adUnitId);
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
        _callback?.onShow(AdMobLogic.AD_TYPE_VIDEO, ad.responseInfo.mediationAdapterClassName, ad.adUnitId);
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
    return _bannerAd != null;
  }

  @override
  Future<bool> isReadyInterstitial() async {
    for (InterstitialAd interstitialAd in _interstitialAdMap.values) {
      if (interstitialAd != null) {
        return true;
      }
    }

    return false;
  }

  @override
  Future<bool> isReadyRewarded() async {
    for (RewardedAd rewardedAd in _rewardedAdMap.values) {
      if (rewardedAd != null) {
        return true;
      }
    }

    return false;
  }

  @override
  void showBanner() {
    log('showBanner');
    if (_bannerAd == null) {
      log('showBanner _bannerAd == null');
      return;
    }
    if (_bannerOverlayEntry != null) {
      log('showBanner _bannerOverlayEntry != null');
      return;
    }

    /// 用overlay的方式显示Banner
    _bannerOverlayEntry = _bannerOverlay();
    Overlay.of(context).insert(_bannerOverlayEntry);

    _callback?.onShow(AdMobLogic.AD_TYPE_BANNER, _bannerAd.responseInfo.mediationAdapterClassName, _bannerAd.adUnitId);
  }

  /// banner + 黑底
  OverlayEntry _bannerOverlay() {
    return OverlayEntry(
      builder: (context) => Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          height: _bannerAd.size.height + MediaQuery.of(context).padding.bottom,
          color: Colors.black,
          alignment: Alignment.topCenter,
          child: AdWidget(ad: _bannerAd),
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
        _setInterstitialCallback(_interstitialAdMap[id]);
        _interstitialAdMap[id]?.show();
        _interstitialAdMap[id] = null;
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
        _setRewardedCallback(_rewardedAdMap[id]);
        _rewardedAdMap[id]?.show(onUserEarnedReward: (ad, rewardItem) {
          // 激励视频获得奖励
          _callback?.onRewarded(AdMobLogic.AD_TYPE_VIDEO);
        });
        _rewardedAdMap[id] = null;
        return;
      }
    }
  }

  @override
  Future<int> getBannerHeight() async {
    return _bannerAd?.size?.height ?? 0;
  }

  @override
  void hideBanner() {
    _bannerAd?.dispose();
    _bannerAd = null;
    _bannerOverlayEntry?.remove();
    _bannerOverlayEntry = null;
    _loadBanner();

    _callback?.onClosed(AdMobLogic.AD_TYPE_BANNER);
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    _interstitialAdMap?.forEach((key, value) {
      value?.dispose();
    });
    _rewardedAdMap.forEach((key, value) {
      value?.dispose();
    });

    _bannerDelayLoadTimer?.cancel();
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
