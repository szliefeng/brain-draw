import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:flutter/material.dart';

class AdMobModel with ChangeNotifier {
  BuildContext context;
  AdMobLogic logic;

  //考虑到间隔时间，是否屏蔽广告，是否加载完成
  bool isBanner = false; //是否显示
  bool isInterstitial = false; //是否处于可以点击状态
  bool isRewarded = false; //是否处于可以点击状态

  //当前版本是否屏蔽广告
  // true:屏蔽广告，不显示广告   false:不屏蔽广告，需要显示广告
  bool isVersionNameBlockAd = false;

  bool _isInit = false;

  AdMobModel() {
    logic = AdMobLogic(this);
  }

  Future init(bool isVip, bool isPayRemoveAd) async {
    if (_isInit) return;
    _isInit = true;

    logic
      ..setConfig(isVipRemoveAd: isVip, isPayRemoveAd: isPayRemoveAd)
      ..init();
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}
