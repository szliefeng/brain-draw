import 'package:bestBrain/model/logic/pay_logic.dart';
import 'package:bestBrain/model/provider/ad_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:provider/provider.dart';

import 'admob_model.dart';

class PayModel with ChangeNotifier {
  BuildContext? context;
late   PayLogic logic;

late   AdMobModel adMobModel;

late   AdModel adModel;

  //已购买的商品
  List<PurchaseDetails> verifyList = [];

  //待售的商品
  List<ProductDetails> productList = [];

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

      await logic.getCache();
      await logic.connection();
      await logic.getPayData();
    }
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
