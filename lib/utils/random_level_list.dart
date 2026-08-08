import 'dart:math';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/order_list_db_provider.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';

import 'dart:developer' as developer;

class RandomLevelList {
  static RandomLevelList? _instance;

  static RandomLevelList getInstance() {
    _instance ??= RandomLevelList._();
    return _instance!;
  }

  RandomLevelList._();

  List<String> _preList = [];

  List<OrderListDbProvider> _afterList = [];

late   OrderListDbProvider _db;

late   Random _random;

  int get level => _preList.length;

  RemoteConfigModel? _remoteConfigModel;

  ///第一次进入，此时需要判断是否是已经玩过的人，如果是，则需要记录当前的关卡顺序，若不是，则置为空集合
  Future firstInit(RemoteConfigModel model) async {
    this._remoteConfigModel = model;

    var sp = await SpUtil.instance;
    var level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    var orderList = sp.getStringList(SharedPreferencesKeys.leftOrderLevelList) ?? [];

    //老用户第一次进入的时候， 会记录当前已通关的顺序。
    if (level > 0 && orderList.isEmpty) {
      model.levelList.getRange(0, level + 1).forEach((element) {
        orderList.add(element.umentTag);
      });
      sp.putStringList(SharedPreferencesKeys.leftOrderLevelList, orderList);
    } else if (level == 0 && orderList.isEmpty) {
      //新用户进入,默认设置一个顺序
      orderList.add(model.levelList.first.umentTag);
    }

    _db = OrderListDbProvider();
    //初始化数据库
    for (var i = 0; i < model.levelList.length; i++) {
      await _db.addOrder(model.levelList[i].umentTag, level: i, order: 0);
    }

    _preList = orderList.toList();
    _afterList = (await _db.queryOrderList()) ?? [];

    //删除已经固定顺序的关卡
    for (var s in _preList) {
      _afterList.removeWhere((element) => element.umentTag == s);
    }

    developer.log('order_list 1111--> ${_preList.length}  ---  ${_preList.toString()}');

    developer.log('order_list 2222--> ${_afterList.length} --- ${_afterList.toString()}');

    //排序
    _sort();

    _random = Random();
  }

  ///添加一条顺序到记录中
  Future addRecord(bool isPass, bool isNewLevel, {int? level}) async {
    if (!isNewLevel) return;

    if (isPass) {
      /// 过关后 把右边的关卡 放一个到左边来  作为下一关
      if(_afterList.length > 0){
        var provider = _afterList.removeAt(0);
        _preList.add(provider.umentTag);
      }
    } else {
      //先删除随机的关卡作为新的关卡，然后将替换下来的重新加进列表，优先级+2
      var nextInt = _random.nextInt(_afterList.length);
      var provider = _afterList.removeAt(nextInt);
      var last = _preList[level!];
      await _db.addOrder(last, order: 2);
      var queryOrder = await _db.queryOrder(last);
      if (queryOrder != null) {
        _afterList.add(queryOrder);
      }
      _preList[level!] = provider.umentTag;
      _sort();
    }
    _saveOrderList();
  }

  ///按照优先级排序， order大的排后面。
  void _sort() {
    _insertionSort(_afterList);
    developer.log('order_list sort --> ${_afterList.toString()}');
  }

  ///保存顺序列表
  Future _saveOrderList() async {
    var sp = await SpUtil.instance;
    sp.putStringList(SharedPreferencesKeys.leftOrderLevelList, _preList);
  }

  BaseGameBean getGameBean(int level) {
    var list = _remoteConfigModel?.levelList ?? gameNormalList;
    if (list.isEmpty) {
      list = gameNormalList;
    }
    if (list.isEmpty) {
      //内置列表也为空时兜底（实际不会发生）
      return const BaseGameBean('unknown');
    }

    //保证下标合法，避免越界
    var safeLevel = level < list.length ? level : list.length - 1;

    if (level < 3) {
      return list[safeLevel];
    }

    try {
      var tag = _preList.isNotEmpty && level < _preList.length ? _preList[level] : null;
      return list.firstWhere((element) => element.umentTag == tag, orElse: () => list[safeLevel]);
    } catch (e) {
      return list[safeLevel];
    }
  }

  ///插入排序
  List<OrderListDbProvider> _insertionSort(List<OrderListDbProvider> arr) {
    for (var i = 1; i < arr.length; i++) {
      var temp = arr[i];
      int j = i - 1;
      while ((j >= 0) && (temp.order < arr[j].order)) {
        arr[j + 1] = arr[j];
        --j;
      }
      arr[j + 1] = temp;
    }
    return arr;
  }
}
