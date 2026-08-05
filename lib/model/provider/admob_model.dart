import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/device_util.dart';
import 'package:provider/provider.dart';

import 'global_model.dart';
import 'pay_model.dart';

class AdMobModel with ChangeNotifier {
  BuildContext? context;

late   AdMobLogic logic;

late   RemoteConfigModel remoteConfigModel;

late   PayModel payModel;

late   GlobalModel globalModel;

  //考虑到间隔时间，是否屏蔽广告，是否加载完成
  bool _isBanner = false; //是否显示
  bool isInterstitial = false; //是否处于可以点击状态
  bool isRewarded = false; //是否处于可以点击状态

  //当前版本是否屏蔽广告
  // true:屏蔽广告，不显示广告   false:不屏蔽广告，需要显示广告
  bool isVersionNameBlockAd = false;

  OverlayEntry? _overlayEntry;

  bool get isBanner => _isBanner;

  int bannerHeight = 0;

  set isBanner(bool value) {
    _isBanner = value;

    debugPrint('isBanner  $value');

    // AdMobAdManager已经处理了添加Banner的Overlay 这里不再处理
    // if (context != null) {
    //   if (_isBanner && _overlayEntry == null) {
    //     debugPrint('showBanner Overlay');
    //
    //     _overlayEntry = _bannerOverlay();
    //     Overlay.of(context).insert(_overlayEntry);
    //   } else if (!_isBanner && _overlayEntry != null) {
    //     _overlayEntry?.remove();
    //     _overlayEntry = null;
    //   }
    // }
  }

  AdMobModel() {
    logic = AdMobLogic(this);
  }

  void setContext(BuildContext context){
    if(this.context == null){
      this.context = context;
      this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);
      this.payModel = Provider.of<PayModel>(context, listen: false);
      this.globalModel = Provider.of<GlobalModel>(context, listen: false);

      logic.initAd();
      logic.getConfig();
    }
  }

  // OverlayEntry _bannerOverlay() {
  //   return OverlayEntry(
  //     builder: (context) => Align(
  //       alignment: Alignment.bottomCenter,
  //       child: Container(
  //         height: bannerHeight + MediaQuery.of(context).padding.bottom,
  //         color: Colors.black,
  //       ),
  //     ),
  //   );
  // }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic.dispose();
    super.dispose();
  }
}