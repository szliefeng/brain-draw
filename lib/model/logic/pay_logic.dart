import 'dart:async';
import 'dart:io';

import 'package:bestBrain/dialog/loading_dialog.dart';
import 'package:bestBrain/dialog/reward_success_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_ad_manager_plugin/model/ad_manager.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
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

  final List<String> _productIds = <String>[
    SKU_YEAR,
    SKU_MONTH,
    SKU_WEEK,
    SKU_REMOVE_AD,
    TIP_10,
    TIP_20,
    TIP_40
  ]; //所有的商品id
  final List<String> _consumableIds = <String>[TIP_10, TIP_20, TIP_40]; //需要消费的商品id

  StreamSubscription<List<PurchaseDetails>> _subscription;
  final bool kAutoConsume = true;

  //商店是否可用
  bool isAvailable = false;

  Timer _timer;

  PayLogic(this._model);

  void initListener() {
    _subscription = InAppPurchaseConnection.instance.purchaseUpdatedStream.listen((purchaseDetailsList) {
      _listenToPurchaseUpdated(purchaseDetailsList);
    }, onDone: () {
      _subscription?.cancel();
      _subscription = null;
    });
  }

  Future init() async {
    await _getVipCache();
    await _getRemoveAdCache();
    //无法连接到商店
    if (await _connect() == false) {
      debugPrint('无法连接到商店');
      _timer?.cancel();
      _timer = Timer(Duration(seconds: 10), () => init());
      return;
    }

    if (await _getProductList() == false) {
      debugPrint('网络不可用 无法获取待售商品');
      _timer?.cancel();
      _timer = Timer(Duration(seconds: 10), () => init());
      return;
    }

    await _getPurchasesList();
    await _checkVipState();
    await _checkRemoveAdState();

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
        .catchError((e) => debugPrint('purchase isAvailable error: $e'));

    isAvailable ??= false;

    return isAvailable;
  }

  //购买的监听
  void _listenToPurchaseUpdated(List<PurchaseDetails> purchaseDetailsList) {
    purchaseDetailsList.forEach((PurchaseDetails purchaseDetails) async {
      bool isConsumable = false;

      if (purchaseDetails.status == PurchaseStatus.pending) {
        debugPrint('-----> pending');
      } else {
        if (purchaseDetails.status == PurchaseStatus.error) {
          debugPrint('----> error');
          debugPrint('购买失败 error: ${purchaseDetails.error.code}');
        } else if (purchaseDetails.status == PurchaseStatus.purchased) {
          debugPrint('-----> purchased');
          debugPrint('购买成功 ${purchaseDetails.productID}');

          if (Platform.isIOS) {
            if (await _verifyPurchaseIOS(purchaseDetails) != true) {
              //关闭loading弹框
              debugPrint('关闭loading弹框');
              _safePop();
              return;
            }
          }

          if (!_isConsumable(purchaseDetails.productID)) {
            //不需要消耗的商品，添加到已购买列表
            _model.verifyList.add(purchaseDetails);
            _checkVipState();
            _checkRemoveAdState();
          } else {
            //需要消耗的商品
            isConsumable = _checkConsumableState(purchaseDetails);
          }

          //购买vip成功 关闭vip弹框
          if (purchaseDetails.productID == SKU_MONTH ||
              purchaseDetails.productID == SKU_WEEK ||
              purchaseDetails.productID == SKU_YEAR) {
            _safePop(true);
          }

          if (purchaseDetails.productID == SKU_REMOVE_AD) {
            ///购买去广告成功
            AdjustHelper.adjustTrackEvent(AdjustHelper.remove_ad_id);
          }

          if (Platform.isAndroid) {
            if (!kAutoConsume && _isConsumable(purchaseDetails.productID)) {
              InAppPurchaseConnection.instance.consumePurchase(purchaseDetails);
            }
          }

          if (Platform.isIOS) {
            await InAppPurchaseConnection.instance.completePurchase(purchaseDetails);
          }
        }

        //关闭loading弹框
        debugPrint('关闭loading弹框');
        _safePop();

        if (isConsumable) {
          _rewardConsumableState(purchaseDetails);
        }
      }
    });
  }

  bool _checkConsumableState(PurchaseDetails details) {
    if (details.productID == TIP_10) {
      umengEvent(name: "click_store_tip_10");
      FlutterUmplus.pay(1.99, 10, Platform.isIOS ? 9 : 1);
      AdjustHelper.adjustTrackEvent(AdjustHelper.buy_tip_10);
    } else if (details.productID == TIP_20) {
      umengEvent(name: "click_store_tip_20");
      FlutterUmplus.pay(2.99, 20, Platform.isIOS ? 9 : 1);
      AdjustHelper.adjustTrackEvent(AdjustHelper.buy_tip_20);
    } else if (details.productID == TIP_40) {
      umengEvent(name: "click_store_tip_40");
      FlutterUmplus.pay(4.99, 40, Platform.isIOS ? 9 : 1);
      AdjustHelper.adjustTrackEvent(AdjustHelper.buy_tip_40);
    }
    _model.refresh();
    return true;
  }

  void _rewardConsumableState(PurchaseDetails details) {
    if (details.productID == TIP_10) {
      Provider.of<GlobalModel>(_model.context, listen: false).logic.increaseTipCount(10);
      showRewardSuccessDialog(_model.context, award: 10);
    } else if (details.productID == TIP_20) {
      Provider.of<GlobalModel>(_model.context, listen: false).logic.increaseTipCount(20);
      showRewardSuccessDialog(_model.context, award: 20);
    } else if (details.productID == TIP_40) {
      Provider.of<GlobalModel>(_model.context, listen: false).logic.increaseTipCount(40);
      showRewardSuccessDialog(_model.context, award: 40);
    }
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

    _model.verifyList = [];
    if (response.pastPurchases.isEmpty) {
      debugPrint('pastPurchases.isEmpty  return');
      return true;
    }

    debugPrint('开始验证');

    for (PurchaseDetails purchaseDetails in response.pastPurchases) {
      if (Platform.isIOS) {
        await InAppPurchaseConnection.instance.completePurchase(purchaseDetails);
      }

      //验证
      if (await _verifyPurchase(purchaseDetails) == true) {
        _model.verifyList.add(purchaseDetails);
      }
    }

    debugPrint('验证完成');

    return true;
  }

  Future<bool> _verifyPurchase(PurchaseDetails purchaseDetails) async {
    if (Platform.isIOS) {
      var status = await _verifyPurchaseIOS(purchaseDetails);
      debugPrint('验证 id: ${purchaseDetails.productID}  status: $status');
      return status;
    }

    debugPrint('${purchaseDetails.productID}');

    return true;
  }

  Future<bool> _verifyPurchaseIOS(PurchaseDetails purchaseDetails, {bool isSandbox = false}) async {
    debugPrint('dio  _verifyPurchaseIOS');

    //先用正式网址验证 如果返回21007 再用沙盒网址验证
    var url =
        isSandbox ? 'https://sandbox.itunes.apple.com/verifyReceipt' : 'https://buy.itunes.apple.com/verifyReceipt';

    var completer = Completer<bool>();

    Dio().post(
      url,
      data: {
        'receipt-data': purchaseDetails.verificationData.localVerificationData,
        'password': '6d7d81b4c7d9484b88906fb9ad4e1159'
      },
    ).then((result) {
//      debugPrint('productID:${purchaseDetails.productID}  result: $result}');
      if (result == null) {
        return completer.complete(false);
      } else {
        Map map = result.data;
        debugPrint('status  ${map['status']}');

        if (map['status'] == 21007) {
          return completer.complete(_verifyPurchaseIOS(purchaseDetails, isSandbox: true));
        } else if (map['status'] == 0) {
          //成功
          if (purchaseDetails.productID == SKU_MONTH ||
              purchaseDetails.productID == SKU_WEEK ||
              purchaseDetails.productID == SKU_YEAR) {
            //如果是订阅 判断时间是否满足
            List inAppList = map['receipt']['in_app'];
            inAppList = inAppList?.map((json) => int.tryParse(json['expires_date_ms']))?.toList();
            inAppList?.sort((a, b) => b.compareTo(a));

            int expiresDate = inAppList?.first ?? 0;

            debugPrint(
                '${purchaseDetails.productID}   currentTime: ${DateTime.now().millisecondsSinceEpoch}   expiresDate: $expiresDate');

            return completer.complete(DateTime.now().millisecondsSinceEpoch < expiresDate);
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

  //判断已购买的商品中是否有这个
  bool _checkPurchases(String id) {
    bool state = false;
    _model.verifyList?.forEach((purchaseDetails) {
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
      if (details.id == SKU_REMOVE_AD) {
        _model.priceRemoveAd = details.price;
      } else if (details.id == SKU_WEEK) {
        _model.priceVipWeek = details.price;
      } else if (details.id == SKU_MONTH) {
        _model.priceVipMonth = details.price;
      } else if (details.id == SKU_YEAR) {
        _model.priceVipYear = details.price;
      } else if (details.id == TIP_10) {
        _model.priceTip10 = details.price;
      } else if (details.id == TIP_20) {
        _model.priceTip20 = details.price;
      } else if (details.id == TIP_40) {
        _model.priceTip40 = details.price;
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

    _model.verifyList?.forEach((purchaseDetails) {
      if (purchaseDetails.productID == SKU_MONTH ||
          purchaseDetails.productID == SKU_WEEK ||
          purchaseDetails.productID == SKU_YEAR) {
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

  /// --------- 判断非消耗品的状态  removeAd -----
  Future<bool> _checkRemoveAdState() async {
    debugPrint('判断非消耗品的状态 remvoeAd');
    if (!isAvailable) return false;
    //没有查询到待售商品
    if (_model.productList.isEmpty) return false;

    bool state = false;

    _model.verifyList?.forEach((purchaseDetails) {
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

  Future paySku(String sku) async {
    showLoadingDialog(_model.context, bg: true);

    if (await _connect() == false) {
      debugPrint('商店不可用');
      showToast(Platform.isIOS
          ? S.of(_model.context).connect_store_error_ios
          : S.of(_model.context).connect_store_error_android);

      debugPrint('关闭loading弹框');
      _safePop();
      return;
    }

    //获取待售商品
    if (await _getProductList() == false) {
      debugPrint('网络不可用');

      showToast(S.of(_model.context).network_error);

      debugPrint('关闭loading弹框');
      _safePop();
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
      _safePop();
      return;
    }

    //查询已购买的商品
    bool state = await _getPurchasesList();

    if (!state) {
      //查询失败，没有登录
      showToast(
          Platform.isIOS ? S.of(_model.context).query_store_error_ios : S.of(_model.context).query_store_error_android);

      debugPrint('查询失败，没有登录');

      debugPrint('关闭loading弹框');
      _safePop();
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
      _safePop();
      return;
    }

    //判断这个商品是否是需要消费的商品
    if (_isConsumable(productDetails.id)) {
      await InAppPurchaseConnection.instance.buyConsumable(
          purchaseParam: PurchaseParam(productDetails: productDetails), autoConsume: kAutoConsume || Platform.isIOS);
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
      _safePop();
      return;
    }

    //获取待售商品
    if (await _getProductList() == false) {
      debugPrint('网络不可用');

      showToast(S.of(_model.context).network_error);

      debugPrint('关闭loading弹框');
      _safePop();
      return;
    }

    bool state = await _getPurchasesList();

    if (!state) {
      //查询失败，没有登录
      showToast(
          Platform.isIOS ? S.of(_model.context).query_store_error_ios : S.of(_model.context).query_store_error_android);

      debugPrint('查询失败，没有登录');

      debugPrint('关闭loading弹框');
      _safePop();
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
    _safePop();
  }

  //从后台切到前台时，刷新状态
  Future updateState() async {
//    debugPrint('更新商店状态');
//
//    _timer?.cancel();
//    _timer = Timer(Duration(seconds: 2), () => init());
  }

  void _safePop<T extends Object>([T result]) {
    if (Navigator.canPop(_model.context)) Navigator.pop(_model.context, result);
  }

  void dispose() {
    _timer?.cancel();
    _subscription?.cancel();
    _subscription = null;
  }
}
