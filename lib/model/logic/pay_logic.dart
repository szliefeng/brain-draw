import 'dart:async';
import 'dart:io';

import 'package:bestBrain/dialog/loading_dialog.dart';
import 'package:bestBrain/dialog/reward_success_dialog/reward_light_coin_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_ad_manager_plugin/model/ad_manager.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:in_app_purchase_android/in_app_purchase_android.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

class PayLogic {
  final PayModel _model;

  static final String SKU_YEAR = Platform.isIOS ? 'vip_year' : 'vip_year';
  static final String SKU_MONTH = Platform.isIOS ? 'vip_month' : 'vip_month';
  static final String SKU_WEEK = Platform.isIOS ? 'vip_week' : 'vip_week';
  static final String SKU_REMOVE_AD = Platform.isIOS ? 'remove_ad_brain_draw' : 'remove_ad';

  static final String TIP_10 = Platform.isIOS ? 'tip_10_brain_draw' : 'tip_10';
  static final String TIP_20 = Platform.isIOS ? 'tip_20_brain_draw' : 'tip_20';
  static final String TIP_40 = Platform.isIOS ? 'tip_40_brain_draw' : 'tip_40';

  //所有订阅的商品id
  final List<String> _subscriptionIds = <String>[
    SKU_YEAR,
    SKU_MONTH,
    SKU_WEEK,
  ];

  //所有的商品id
  final List<String> _productIds = <String>[
    SKU_REMOVE_AD,
    TIP_10,
    TIP_20,
    TIP_40,
  ];

  //需要消费的商品id
  final List<String> _consumableIds = <String>[
    TIP_10,
    TIP_20,
    TIP_40,
  ];

late   StreamSubscription<List<PurchaseDetails>> _purchaseUpdatedSubscription;

late   Timer _timer;

  bool _showLoading = false;

  PayLogic(this._model);

  Future<void> connection() async {
    // in_app_purchase 无需手动初始化

    _purchaseUpdatedSubscription ??= InAppPurchase.instance.purchaseStream.listen((purchases) {
      for (final PurchaseDetails purchase in purchases) {
        debugPrint('purchase-updated: ${purchase.productID} status: ${purchase.status}');
        purchaseUpdate(purchase);
      }
    });
  }

  void purchaseUpdate(PurchaseDetails purchasedItem) async {
    if (purchasedItem.status == PurchaseStatus.pending) return;

    if (purchasedItem.status == PurchaseStatus.error ||
        purchasedItem.status == PurchaseStatus.canceled) {
      _dismissLoadingDialog();
      return;
    }

    //验证
    var state = await _verifyPurchase(purchasedItem);

    if (state) {
      if (!_consumableIds.contains(purchasedItem.productID)) {
        //不需要消耗的商品，添加到已购买列表
        _model.verifyList.add(purchasedItem);
        await _checkVipState();
        await _checkRemoveAdState();
        _model.refresh();
      }

      //确认
      await InAppPurchase.instance.completePurchase(purchasedItem);

      //关闭loading弹框
      if (_showLoading) _dismissLoadingDialog();

      if (_consumableIds.contains(purchasedItem.productID)) {
        //需要消耗的商品
        _checkConsumableState(purchasedItem);
        _rewardConsumableState(purchasedItem);
      } else {
        if (purchasedItem.productID == SKU_REMOVE_AD) {
          AdjustHelper.adjustTrackEvent(AdjustHelper.remove_ad_id);
          umengEvent(name: "remove_ad");
        }
      }

//      if (_subscriptionIds.contains(purchasedItem.productID)) {
      //购买vip成功 关闭vip弹框
      if (Navigator.canPop(_model.context!) && _model.inVipPage) Navigator.pop(_model.context!, true);
//      }
    } else {
      _dismissLoadingDialog();
    }
  }

  bool _checkConsumableState(PurchaseDetails purchasedItem) {
    if (purchasedItem.productID == TIP_10) {
      umengEvent(name: "click_store_tip_10");
      umengPay(1.99, 10, Platform.isIOS ? 9 : 1);
      AdjustHelper.adjustTrackEvent(AdjustHelper.buy_tip_10);
    } else if (purchasedItem.productID == TIP_20) {
      umengEvent(name: "click_store_tip_20");
      umengPay(2.99, 20, Platform.isIOS ? 9 : 1);
      AdjustHelper.adjustTrackEvent(AdjustHelper.buy_tip_20);
    } else if (purchasedItem.productID == TIP_40) {
      umengEvent(name: "click_store_tip_40");
      umengPay(4.99, 40, Platform.isIOS ? 9 : 1);
      AdjustHelper.adjustTrackEvent(AdjustHelper.buy_tip_40);
    }
    _model.refresh();
    return true;
  }

  void _rewardConsumableState(PurchaseDetails details) {
    if (details.productID == TIP_10) {
      Provider.of<PlayerModel>(_model.context!, listen: false).logic.add(light: 10, coin: 100, method: '商店购买1.99');
      umengEvent(name: "buy_tip_10");
      showRewardSuccessDialog(_model.context!, light: 10, coin: 100, type: TYPE_STORE);
    } else if (details.productID == TIP_20) {
      Provider.of<PlayerModel>(_model.context!, listen: false).logic.add(light: 20, coin: 200, method: '商店购买2.99');
      umengEvent(name: "buy_tip_20");
      showRewardSuccessDialog(_model.context!, light: 20, coin: 200, type: TYPE_STORE);
    } else if (details.productID == TIP_40) {
      Provider.of<PlayerModel>(_model.context!, listen: false).logic.add(light: 40, coin: 400, method: '商店购买4.99');
      umengEvent(name: "buy_tip_40");
      showRewardSuccessDialog(_model.context!, light: 40, coin: 400, type: TYPE_STORE);
    }
  }

  Future getCache() async {
    await _getVipCache();
    await _getRemoveAdCache();

    _model.adMobModel.logic.updatePayState();

    AdManager.instance.updateVipState(_model.isVip);
    AdManager.instance.updateRemoveAdState(_model.isVip);
    _model.adModel.logic.updateHomeAd();
  }

  Future getPayData() async {
    if (await _getProductList() == false) {
      debugPrint('网络不可用 无法获取待售商品');
      _timer?.cancel();
      _timer = Timer(Duration(seconds: 10), () => getPayData());
      return;
    }

    await _getPurchasesList();
    await _checkVipState();
    await _checkRemoveAdState();
  }

  Future _getVipCache() async {
    SpUtil sp = await SpUtil.instance;

    _model.isVip = sp.getBool(SharedPreferencesKeys.vip) ?? false;
  }

  Future _getRemoveAdCache() async {
    SpUtil sp = await SpUtil.instance;

    bool removeAd = sp.getBool(SharedPreferencesKeys.removeAd) ?? false;

    _model.isPayRemoveAd = removeAd;
  }

  //获取已购买的非消耗商品
  Future<bool> _getPurchasesList() async {
    debugPrint('查询已购买的非消耗品');

    // 恢复购买，结果会通过 purchaseStream(status=restored) 回调到 purchaseUpdate 中验证
    try {
      await InAppPurchase.instance.restorePurchases();
    } catch (e) {
      debugPrint('restorePurchases error: $e');
      return false;
    }

    return true;
  }

  Future<bool> _verifyPurchase(PurchaseDetails purchasedItem) async {
    if (Platform.isIOS) {
      debugPrint('验证  ${purchasedItem.productID}  ${purchasedItem.status}');
      var status = await _verifyPurchaseIOS(purchasedItem);
      debugPrint('验证结果 id: ${purchasedItem.productID}  status: $status');
      return status;
    } else if (Platform.isAndroid) {
      debugPrint('验证  ${purchasedItem.productID}  -  $purchasedItem ');
      var status = await _verifyPurchaseAndroid(purchasedItem);
      debugPrint('验证结果 id: ${purchasedItem.productID}  status: $status');
      return status;
    }

    return true;
  }

  Future<bool> _verifyPurchaseAndroid(PurchaseDetails purchasedItem) async {
    //暂时采用  关了自动续费  就算过期
    if (_subscriptionIds.contains(purchasedItem.productID)) {
      if (purchasedItem is GooglePlayPurchaseDetails) {
        return purchasedItem.billingClientPurchase.isAutoRenewing;
      }
      return false;
    } else {
      return true;
    }
  }

  Future<bool> _verifyPurchaseIOS(PurchaseDetails purchasedItem, {bool isSandbox = false}) async {
    debugPrint('dio  _verifyPurchaseIOS');
    //先用正式网址验证 如果返回21007 再用沙盒网址验证
    var url = isSandbox ? 'https://sandbox.itunes.apple.com/verifyReceipt' : 'https://buy.itunes.apple.com/verifyReceipt';

    var completer = Completer<bool>();

    Dio().post(
      url,
      data: {'receipt-data': purchasedItem.verificationData.serverVerificationData, 'password': '0e2970f49f224df3a4dbabed671dd096'},
    ).then((result) {
//      debugPrint('productID:${purchasedItem.productID}  result: $result}');
      if (result == null) {
        return completer.complete(false);
      } else {
        Map map = result.data;
        debugPrint('status  ${map['status']}');

        if (map['status'] == 21007) {
          return completer.complete(_verifyPurchaseIOS(purchasedItem, isSandbox: true));
        } else if (map['status'] == 0) {
          //成功
          if (_subscriptionIds.contains(purchasedItem.productID)) {
            //如果是订阅 判断时间是否满足
            final rawInAppList = (map['receipt']['in_app'] as List?) ?? const [];
            final List<int?> inAppList = rawInAppList
                .map((json) => int.tryParse(json['expires_date_ms']))
                .toList()
              ..sort((a, b) => (b ?? 0).compareTo(a ?? 0));

            int expiresDate = inAppList.first ?? 0;

            var headerDate = result.headers.map['date']![0];
            var headerDateTime = HttpDate.parse(headerDate).millisecondsSinceEpoch;

            var status = headerDateTime < expiresDate;

            debugPrint('headerDateTime:  $headerDateTime    expiresDate:  $expiresDate    status: $status');

            return completer.complete(status);
          } else {
            return completer.complete(true);
          }
        } else {
          return completer.complete(false);
        }
      }
    }).catchError((error) {
      debugPrint('error: $error');
      completer.complete(false);
    });

    return completer.future;
  }

  //获取待售的商品
  Future<bool> _getProductList() async {
    if (_model.productList.isNotEmpty) return true;

    try {
      debugPrint('查询商品列表');
      final Set<String> identifiers = {..._subscriptionIds, ..._productIds};
      final ProductDetailsResponse response = await InAppPurchase.instance.queryProductDetails(identifiers);
      final List<ProductDetails> productList = response.productDetails;

      if (Platform.isAndroid) {
        _model.productList
            .addAll(productList.where((item) => _subscriptionIds.contains(item.id)).toList());
      }
      _model.productList.addAll(productList.where((item) => _productIds.contains(item.id)).toList());
    } catch (e) {
      print(e);
      return false;
    }

    _model.productList.forEach((item) {
      if (item.id == SKU_REMOVE_AD) {
        _model.priceRemoveAd = item.price;
      } else if (item.id == SKU_WEEK) {
        _model.priceVipWeek = item.price;
      } else if (item.id == SKU_MONTH) {
        _model.priceVipMonth = item.price;
      } else if (item.id == SKU_YEAR) {
        _model.priceVipYear = item.price;
      } else if (item.id == TIP_10) {
        _model.priceTip10 = item.price;
      } else if (item.id == TIP_20) {
        _model.priceTip20 = item.price;
      } else if (item.id == TIP_40) {
        _model.priceTip40 = item.price;
      }
    });

    _model.refresh();

    return _model.productList.isNotEmpty;
  }

  /// --------- 判断非消耗品的状态  vip -----
  Future<bool> _checkVipState() async {
    debugPrint('判断非消耗品的状态 vip');

    //没有查询到待售商品
    if (_model.productList.isEmpty) return false;

    bool state = false;

    _model.verifyList?.forEach((item) {
      if (_subscriptionIds.contains(item.productID)) {
        state = true;
      }
    });

    debugPrint('_checkVipState $state');

    _updateVipState(state);

    _saveVipCache();

    return state;
  }

  void _updateVipState(bool state) {
    if (_model.isVip == state) return;

    _model.isVip = state;

    _model.adMobModel.logic.updatePayState();

    AdManager.instance.updateVipState(state);
    _model.adModel.logic.updateHomeAd();

    _model.refresh();
  }

  Future _saveVipCache() async {
    SpUtil sp = await SpUtil.instance;

    sp.putBool(SharedPreferencesKeys.vip, _model.isVip);
  }

  /// --------- 判断非消耗品的状态  removeAd -----
  Future<bool> _checkRemoveAdState() async {
    debugPrint('判断非消耗品的状态 remvoeAd');
    //没有查询到待售商品
    if (_model.productList.isEmpty) return false;

    bool state = false;

    _model.verifyList?.forEach((item) {
      if (item.productID == SKU_REMOVE_AD) {
        state = true;
      }
    });

    debugPrint('_checkRemoveAdState $state');

    _updateRemoveAdState(state);

    _saveRemoveAdCache();

    return state;
  }

  void _updateRemoveAdState(bool state) {
    if (_model.isPayRemoveAd == state) return;

    _model.isPayRemoveAd = state;

    _model.adMobModel.logic.updatePayState();

    AdManager.instance.updateRemoveAdState(state);
    _model.adModel.logic.updateHomeAd();

    _model.refresh();
  }

  Future _saveRemoveAdCache() async {
    SpUtil sp = await SpUtil.instance;

    sp.putBool(SharedPreferencesKeys.removeAd, _model.isPayRemoveAd);
  }

  /// -------------------------------------------------

  void paySku(String sku) async {
    _showLoading = true;
    showLoadingDialog(_model.context!, bg: true);

    ProductDetails? details;
    for (final ProductDetails item in _model.productList) {
      if (item.id == sku) {
        details = item;
        break;
      }
    }

    if (details == null) {
      //没有找到商品
      showToast(S.of(_model.context!).network_error);
      _dismissLoadingDialog();
      return;
    }

    final PurchaseParam purchaseParam = PurchaseParam(productDetails: details!);

    if (_consumableIds.contains(sku)) {
      debugPrint('开始购买商品');
      await InAppPurchase.instance.buyConsumable(purchaseParam: purchaseParam);
    } else {
      debugPrint('开始购买订阅/非消耗品');
      await InAppPurchase.instance.buyNonConsumable(purchaseParam: purchaseParam);
    }
  }

  //恢复已购买的非消耗品
  Future restorePurchase() async {
    _showLoading = true;
    showLoadingDialog(_model.context!, bg: true);

    //获取待售商品
    if (await _getProductList() == false) {
      debugPrint('网络不可用');

      showToast(S.of(_model.context!).network_error);

      _dismissLoadingDialog();
      return;
    }

    bool state = await _getPurchasesList();

    if (!state) {
      //查询失败，没有登录
      showToast(Platform.isIOS ? S.of(_model.context!).query_store_error_ios : S.of(_model.context!).query_store_error_android);

      debugPrint('查询失败，没有登录');

      _dismissLoadingDialog();
      return;
    }

    // 等待 purchaseStream 处理恢复的购买
    await Future.delayed(const Duration(seconds: 1));

    bool vipState = await _checkVipState();
    bool removeAdState = await _checkRemoveAdState();

    if (vipState || removeAdState) {
      showToast(S.of(_model.context!).restore_success);
    } else {
      showToast(S.of(_model.context!).restore_error);
    }

    _dismissLoadingDialog();
  }

  //从后台切到前台时，刷新状态
  Future updateState() async {
    if (Platform.isAndroid) {
      debugPrint('更新商店状态');

      _timer?.cancel();
      _timer = Timer(Duration(seconds: 2), () => getPayData());
    }
  }

  void _dismissLoadingDialog() {
    if (_showLoading && Navigator.canPop(_model.context!)) {
      _showLoading = false;
      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context!);
    }
  }

  void dispose() {
    _timer?.cancel();
    _purchaseUpdatedSubscription?.cancel();
    //InAppPurchase.instance.endConnection;
  }
}
