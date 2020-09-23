import 'dart:async';

import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class ShowInterstitialModel extends ChangeNotifier {
  ///计时，每隔一段时间才能show
  Timer _timer;

  ///表示是否允许显示插屏
  bool _isShow = true;

  ///显示插屏
  Future<bool> showInterstitial(BuildContext context, {int level}) async {
    var isValid = await _validLevel(context, level: level);

    debugPrint("ShowInterstitialModel --> showInterstitial: $isValid");

    //表示比远程配置的关卡大
    if (isValid && _isShow) {
      debugPrint("ShowInterstitialModel --> isShow111");

      bool b = await showInterstitialFuture(context);
      debugPrint("ShowInterstitialModel --> isShow222: $b");
      if (b) {
        //表示已经显示，此时应该重置计时
        startTiming(context,level: level);
      }
      return b;
    }
    debugPrint("ShowInterstitialModel --> isShow333");
    return false;
  }

  ///重置开始计时
  void startTiming(BuildContext context, {int level}) async {
    var isValid = await _validLevel(context, level: level);

    debugPrint("ShowInterstitialModel --> startTiming: $isValid");

    if (isValid) {
      _isShow = false;
      _timer?.cancel();

      var showInterstitialTime = Provider.of<RemoteConfigModel>(context, listen: false).showInterstitialTime;
      //开始计时
      _timer = Timer(Duration(seconds: showInterstitialTime), () {
        debugPrint("ShowInterstitialModel --> startTiming111");

        _isShow = true;
      });
    }
  }

  ///验证是否满足关卡条件
  Future<bool> _validLevel(BuildContext context, {int level}) async {

    if (level == null) {
      var sp = await SpUtil.instance;
      level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    }
    var b = level >= Provider.of<RemoteConfigModel>(context, listen: false).showInterstitialAfterLevel - 1;
    debugPrint("ShowInterstitialModel --> _validLevel: $level b: $b");
    return b;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
