import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/ad_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';
import 'package:flutter_inapp_purchase/flutter_inapp_purchase.dart';
import 'package:provider/provider.dart';

import 'admob_model.dart';

class PayModel with ChangeNotifier {
  BuildContext context;
  PayLogic logic;

  AdMobModel adMobModel;

  AdModel adModel;

  //已购买的商品
  List<PurchasedItem> verifyList = [];

  //待售的商品
  List<IAPItem> productList = [];

  //是否是vip
  bool isVip = false;

  //是否购买了去广告
  bool isPayRemoveAd = false;

  String priceRemoveAd = '';
  String priceVipYear = '';
  String priceVipMonth = '';
  String priceVipWeek = '';
  String priceTip10 = '';
  String priceTip20 = '';
  String priceTip40 = '';

  bool _inVipPage = false;

  bool get inVipPage => _inVipPage;

  set inVipPage(bool value) {
    debugPrint('是否在vip页面  $value');
    _inVipPage = value;
  }

  PayModel() {
    logic = PayLogic(this);
  }

  Future setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.adMobModel = Provider.of<AdMobModel>(context, listen: false);
      this.adModel = Provider.of<AdModel>(context, listen: false);

      await logic.connection();
      await logic.init();
    }
  }

  void bindContext(BuildContext context){
    this.context = context;
  }

  void updateVipState(bool state) {
    isVip = state;

    adMobModel.logic.updateVipRemoveAdState(state);

    AdManager.instance.updateVipState(state);

    adModel.logic.updateHomeAd();

    refresh();
  }

  void updateRemoveAdState(bool state) {
    isPayRemoveAd = state;

    adMobModel.logic.updatePayRemoveAdState(state);

    AdManager.instance.updateRemoveAdState(state);

    adModel.logic.updateHomeAd();

    refresh();
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    logic?.dispose();
    super.dispose();
  }
}
