import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/show_interstitial_model.dart';
import 'package:bestBrain/model/provider/vip_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class VipLogic {
  VipModel _model;

  Timer _timer;

  VipLogic(this._model);

  void delayShowClose() {
    _timer = Timer(Duration(seconds: 3), () {
      _model.isCloseEnable = true;
      _model.refresh();
    });
  }

  void onYear() {
    umengEvent(name: 'vip_year');

    _model.payModel.logic.paySku(PayLogic.SKU_YEAR);
  }

  void onMonth() {
    umengEvent(name: 'vip_month');

    _model.payModel.logic.paySku(PayLogic.SKU_MONTH);
  }

  void onWeek() {
    umengEvent(name: 'vip_week');

    _model.payModel.logic.paySku(PayLogic.SKU_WEEK);
  }

  void onRemoveAd() {
    umengEvent(name: "remove_ad");
    _model.payModel.logic.paySku(PayLogic.SKU_REMOVE_AD);
  }

  void onClose() async {
    await Provider.of<ShowInterstitialModel>(_model.context,listen: false).showInterstitial(_model.context);

    umengEvent(name: 'vip_close');

    Navigator.pop(_model.context);
  }

  void onContinue() {
    umengEvent(name: 'vip_continue');

    Navigator.pop(_model.context);
  }

  void onRestorePurchase() {
    umengEvent(name: 'vip_restore_purchase');

    _model.payModel.logic.restorePurchase();
  }

  void onServices() async {
    await Provider.of<ShowInterstitialModel>(_model.context,listen: false).showInterstitial(_model.context);

    umengEvent(name: 'vip_services');

    PageConfig.instance.startPrivacyPage(_model.context);
  }

  void onTerms() async {
    await Provider.of<ShowInterstitialModel>(_model.context,listen: false).showInterstitial(_model.context);

    umengEvent(name: 'vip_terms');

    PageConfig.instance.startTermsPage(_model.context);
  }

  void dispose() {
    _timer?.cancel();
  }
}
