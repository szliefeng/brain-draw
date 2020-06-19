import 'dart:async';
import 'dart:io';

import 'package:bestBrain/dialog/loading_dialog.dart';
import 'package:bestBrain/generated/i18n.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_ad_manager_plugin/model/ad_manager.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:oktoast/oktoast.dart';

class PayLogic {
  final PayModel _model;

  static final String SKU_MONTH = Platform.isAndroid ? 'vip_month' : 'img_text_vip_month';
  static final String SKU_WEEK = Platform.isAndroid ? 'vip_week' : 'vip_week';
  static final String SKU_YEAR = Platform.isAndroid ? 'vip_year_valid' : 'img_text_vip_year';
  static final String SKU_REMOVE_AD = Platform.isAndroid ? 'remove_ad' : 'remove_ad';

  final List<String> _productIds = <String>[
    SKU_MONTH,
    SKU_YEAR,
    SKU_WEEK,
    SKU_REMOVE_AD,
  ]; //所有的商品id
  final List<String> _consumableIds = <String>[]; //需要消费的商品id

  StreamSubscription<List<PurchaseDetails>> _subscription;
  final bool kAutoConsume = true;

  //商店是否可用
  bool isAvailable = false;

  Timer _timer;

  PayLogic(this._model);

  Future init() async {
//    await _getVipCache();
//    await _getRemoveAdCache();
//    //无法连接到商店
//    if (await _connect() == false) {
//      debugPrint('无法连接到商店');
//      _timer?.cancel();
//      _timer = Timer(Duration(seconds: 10), () => init());
//      return;
//    }
//
//    if (await _getProductList() == false) {
//      debugPrint('网络不可用 无法获取待售商品');
//      _timer?.cancel();
//      _timer = Timer(Duration(seconds: 10), () => init());
//      return;
//    }
//
//    await _getPurchasesList();
//    await _checkVipState();
//    await _checkRemoveAdState();

    _initAd();
  }

  Future _initAd() async {
    debugPrint('初始化广告');

    await _model.adMobModel.init(_model.isVip, _model.isPayRemoveAd);

    _model.refresh();

    //内推
    AdManager.instance.updateVipState(_model.isVip);
    AdManager.instance.updateRemoveAdState(_model.isPayRemoveAd);
    _model.adModel.init();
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

  Future<bool> _connect() async {
    if (isAvailable) return isAvailable;

    isAvailable = await InAppPurchaseConnection.instance
        .isAvailable()
        .catchError((e) => debugPrint('pruchase isAvailable error: $e'));

    if (isAvailable == null) isAvailable = false;

    if (!isAvailable) return isAvailable;

    var purchaseUpdates = InAppPurchaseConnection.instance.purchaseUpdatedStream;

    _subscription = purchaseUpdates.listen((purchaseDetailsList) {
      _listenToPurchaseUpdated(purchaseDetailsList);
    }, onError: (e) => debugPrint('purchase error: $e'));

    return isAvailable;
  }

  //购买的监听
  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    purchaseDetailsList.forEach((PurchaseDetails purchaseDetails) async {
      if (purchaseDetails.status == PurchaseStatus.pending) {
        debugPrint('-----> pending');
      } else {
        //关闭loading弹框
        debugPrint('关闭loading弹框');
        Navigator.pop(_model.context);

        if (purchaseDetails.status == PurchaseStatus.error) {
          debugPrint('----> error');
          debugPrint('购买失败 error: ${purchaseDetails.error.code}');
        } else if (purchaseDetails.status == PurchaseStatus.purchased) {
          debugPrint('-----> purchased');
          debugPrint('购买成功 ${purchaseDetails.productID}');

          if (!_isConsumable(purchaseDetails.productID)) {
            //不需要消耗的商品，添加到已购买列表
            _model.purchasesList.add(purchaseDetails);
            _checkVipState();
            _checkRemoveAdState();
          } else {
            //需要消耗的商品
          }
        }
        if (Platform.isIOS) {
          debugPrint('----> completePurchase');
          InAppPurchaseConnection.instance.completePurchase(purchaseDetails);
        } else if (Platform.isAndroid) {
          if (!kAutoConsume && _isConsumable(purchaseDetails.productID)) {
            InAppPurchaseConnection.instance.consumePurchase(purchaseDetails);
          }
        }
      }
    });
  }

  //获取已购买的非消耗商品
  Future<bool> _getPurchasesList() async {
    debugPrint('查询已购买的非消耗品');
    if (!isAvailable) return false;

    var response = await InAppPurchaseConnection.instance.queryPastPurchases();

    if (response.error != null) {
      //Handler the error
      debugPrint('queryPastPurchased error: ${response.error}');
      return false;
    }

    if (response.pastPurchases.isEmpty) {
      debugPrint('pastPurchases.isEmpty  return');
      return true;
    }

    response.pastPurchases.forEach((PurchaseDetails purchaseDetails) {
      debugPrint('已购买  ${purchaseDetails.productID},  ${purchaseDetails.status},');

      if (Platform.isIOS) {
        debugPrint('----> completePurchase');
        InAppPurchaseConnection.instance.completePurchase(purchaseDetails);
      }
    });

    _model.purchasesList = response.pastPurchases;

    return true;
  }

  //判断已购买的商品中是否有这个
  bool _checkPurchases(String id) {
    bool state = false;
    _model.purchasesList?.forEach((purchaseDetails) {
      if (purchaseDetails.productID == id) {
        state = true;
        return;
      }
    });
    return state;
  }

  //获取待售的商品
  Future<bool> _getProductList() async {
    debugPrint('查询待售的商品');

    if (!isAvailable) return false;

    if (_model.productList.isNotEmpty) return true;

    var response = await InAppPurchaseConnection.instance.queryProductDetails(_productIds.toSet());

    if (response.error != null) {
      debugPrint('response error: ${response.error}');
      return false;
    }

    debugPrint('response: ${response.hashCode};  ${response.notFoundIDs}');

    if (response.productDetails.isEmpty) {
      debugPrint('response.productDetails.isEmpty return');
      return false;
    }

    _model.productList = response.productDetails;

    response.productDetails.forEach((details) {
      debugPrint('--> ${details.price}, ${details.id}');
      if (details.id == SKU_REMOVE_AD) {
        _model.priceRemoveAd = details.price;
      } else if (details.id == SKU_YEAR) {
        _model.priceVipYear = details.price;
      } else if (details.id == SKU_MONTH) {
        _model.priceVipMonth = details.price;
      } else if (details.id == SKU_WEEK) {
        _model.priceVipWeek = details.price;
      }
    });

    _model.refresh();

    return true;
  }

  /// --------- 判断非消耗品的状态  vip -----
  Future<bool> _checkVipState() async {
    debugPrint('判断非消耗品的状态 vip');
    if (!isAvailable) return false;

    //没有查询到待售商品
    if (_model.productList.isEmpty) return false;

    bool state = false;

    _model.purchasesList?.forEach((purchaseDetails) {
      if (purchaseDetails.productID == SKU_MONTH ||
          purchaseDetails.productID == SKU_YEAR ||
          purchaseDetails.productID == SKU_WEEK) {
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

    _model.updateVipState(state);
  }

  Future _saveVipCache() async {
    SpUtil sp = await SpUtil.instance;

    sp.putBool(SharedPreferencesKeys.vip, _model.isVip);
  }

  /// ---------

  /// --------- 判断非消耗品的状态  removeAd -----
  Future<bool> _checkRemoveAdState() async {
    debugPrint('判断非消耗品的状态 remvoeAd');
    if (!isAvailable) return false;
    //没有查询到待售商品
    if (_model.productList.isEmpty) return false;

    bool state = false;

    _model.purchasesList?.forEach((purchaseDetails) {
      if (purchaseDetails.productID == SKU_REMOVE_AD) {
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

    _model.updateRemoveAdState(state);
  }

  Future _saveRemoveAdCache() async {
    SpUtil sp = await SpUtil.instance;

    sp.putBool(SharedPreferencesKeys.removeAd, _model.isPayRemoveAd);
  }

  /// ---------

  bool _isConsumable(String id) {
    //判断商品id 是否是需要消费的商品
    return _consumableIds.contains(id);
  }

  // -------------------------------------------------

  void paySku(String sku) async {
    showLoadingDialog(_model.context, bg: true);

    if (await _connect() == false) {
      debugPrint('商店不可用');
      showToast(Platform.isIOS
          ? S.of(_model.context).connect_store_error_ios
          : S.of(_model.context).connect_store_error_android);

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    //获取待售商品
    if (await _getProductList() == false) {
      debugPrint('网络不可用');

      showToast(S.of(_model.context).network_error);

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    ProductDetails productDetails;

    _model.productList?.forEach((details) {
      if (details.id == sku) {
        productDetails = details;
        return;
      }
    });

    if (productDetails == null) {
      showToast(S.of(_model.context).network_error);

      debugPrint('网络不可用');

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    //查询已购买的商品
    bool state = await _getPurchasesList();

    if (!state) {
      //查询失败，没有登录
      showToast(Platform.isIOS
          ? S.of(_model.context).query_store_error_ios
          : S.of(_model.context).query_store_error_android);

      debugPrint('查询失败，没有登录');

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    //是非消耗品， 并且已购买
    if (!_isConsumable(productDetails.id) && _checkPurchases(productDetails.id)) {
      //刷新状态，提示已拥有
      showToast(S.of(_model.context).already_owned);

      debugPrint('已拥有');

      await _checkVipState();
      await _checkRemoveAdState();

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    //判断这个商品是否是需要消费的商品
    if (_isConsumable(productDetails.id)) {
      await InAppPurchaseConnection.instance.buyConsumable(
          purchaseParam: PurchaseParam(productDetails: productDetails),
          autoConsume: kAutoConsume || Platform.isIOS);
    } else {
      await InAppPurchaseConnection.instance
          .buyNonConsumable(purchaseParam: PurchaseParam(productDetails: productDetails));
    }
  }

  //恢复已购买的非消耗品
  Future restorePurchase() async {
    showLoadingDialog(_model.context, bg: true);

    if (await _connect() == false) {
      debugPrint('商店不可用');
      showToast(Platform.isIOS
          ? S.of(_model.context).connect_store_error_ios
          : S.of(_model.context).connect_store_error_android);

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    //获取待售商品
    if (await _getProductList() == false) {
      debugPrint('网络不可用');

      showToast(S.of(_model.context).network_error);

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    bool state = await _getPurchasesList();

    if (!state) {
      //查询失败，没有登录
      showToast(Platform.isIOS
          ? S.of(_model.context).query_store_error_ios
          : S.of(_model.context).query_store_error_android);

      debugPrint('查询失败，没有登录');

      debugPrint('关闭loading弹框');
      Navigator.pop(_model.context);
      return;
    }

    bool vipState = await _checkVipState();
    bool removeAdState = await _checkRemoveAdState();

    if (vipState || removeAdState) {
      showToast(S.of(_model.context).restore_success);
    } else {
      showToast(S.of(_model.context).restore_error);
    }

    debugPrint('关闭loading弹框');
    Navigator.pop(_model.context);
  }

  //从后台切到前台时，刷新状态
  Future updateState() async {
    debugPrint('更新商店状态');

    _timer?.cancel();
    _timer = Timer(Duration(seconds: 2), () => init());
  }

  void dispose() {
    _timer?.cancel();
    _subscription?.cancel();
  }
}
