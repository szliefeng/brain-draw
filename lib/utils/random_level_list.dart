import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/order_list_db_provider.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

class RandomLevelList {
  static RandomLevelList _instance;

  static RandomLevelList getInstance() {
    if (_instance == null) {
      _instance = RandomLevelList._();
    }
    return _instance;
  }

  RandomLevelList._();

  List<String> _preList = [];

  List<OrderListDbProvider> _afterList = [];

  OrderListDbProvider _db;

  ///第一次进入，此时需要判断是否是已经玩过的人，如果是，则需要记录当前的关卡顺序，若不是，则置为空集合
  Future firstInit() async {
    var sp = await SpUtil.instance;
    var level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    var orderList = sp.getStringList(SharedPreferencesKeys.leftOrderLevelList) ?? [];

    //老用户第一次进入的时候， 会记录当前已通关的顺序。
    if (level > 0 && orderList.isEmpty) {
      gameNormalList.getRange(0, level + 1).forEach((element) {
        orderList.add(element.umentTag);
      });
      sp.putStringList(SharedPreferencesKeys.leftOrderLevelList, orderList);
    } else if (level == 0 && orderList.isEmpty) {
      //新用户进入,默认设置一个顺序
      orderList.add(gameNormalList.first.umentTag);
    }

    _db = OrderListDbProvider();
    //默认初始化数据库
    var isInit = sp.getBool(SharedPreferencesKeys.rightOrderLevelList) ?? false;
    if (!isInit) {
      for (var bean in gameNormalList) {
        await _db.addOrder(bean.umentTag);
      }
    }
    _preList = orderList.toList();
    _afterList = await _db.queryOrderList();

    //删除已经固定顺序的关卡
    for (var s in _preList) {
      _afterList.removeWhere((element) => element.umentTag == s);
    }

    debugPrint('order_list 1111--> ${_preList.length}');

    debugPrint('order_list 2222--> ${_afterList.length}');

    //排序
    _sort();
  }

  ///添加一条顺序到记录中
  Future addRecord(bool isPass, bool isNewLevel) async {
    if (!isNewLevel) return;

    if (isPass) {
      var provider = _afterList.removeAt(0);
      _preList.add(provider.umentTag);
    } else {
      //先删除第一个作为新的关卡，然后将替换下来的重新加进列表，优先级+2
      var provider = _afterList.removeAt(0);
      var last = _preList.last;
      await _db.addOrder(last, order: 2);
      var queryOrder = await _db.queryOrder(last);
      _afterList.add(queryOrder);
      _preList.last = provider.umentTag;
      _sort();
    }
    _saveOrderList();
  }

  ///按照优先级排序， order大的排后面。
  void _sort() {
    _afterList.sort((left, right) => left.order.compareTo(right.order));
  }

  ///保存顺序列表
  Future _saveOrderList() async {
    var sp = await SpUtil.instance;
    sp.putStringList(SharedPreferencesKeys.leftOrderLevelList, _preList);
  }

  GameProfileBean getGameProfileBean(int level) {
    debugPrint('order_list 3333--> ${_preList.length}');
    if (level < 3) {
      return gameNormalList[level];
    }

    try {
      return gameNormalList.firstWhere((element) => element.umentTag == _preList[level], orElse: () => gameNormalList[level]);
    } catch (e) {
      return gameNormalList[level];
    }
  }
}
