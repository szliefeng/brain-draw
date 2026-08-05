import 'dart:collection';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';

enum ItemType {
  light,
}

enum SystemType {
  pet,
  story,
  detective,
}

const Map<int, String> _playTypeMap = {
  1: '主线模式',
  2: '故事模式',
  4: '大侦探模式',
  8: '宠物关卡模式',
  9: '擦一擦',
};

const Map<ItemType, String> _itemTypeMap = {
  ItemType.light: '灯泡',
};

const Map<SystemType, String> _systemTypeMap = {
  SystemType.pet: '宠物玩法',
  SystemType.story: '故事玩法',
  SystemType.detective: '大侦探',
};

const int _ITEM_CODE = 40000;
const int _SYSTEM_CODE = 50000;

///40000 表示物品ID 50000表示系统id
class BuriedPointUtils {
  static BuriedPointUtils get instance => _getInstance();

  static BuriedPointUtils? _instance;

  static BuriedPointUtils _getInstance() {
    if (_instance == null) {
      _instance = BuriedPointUtils._();
    }
    return _instance!;
  }

  BuriedPointUtils._();

  ///时间
  int? _time;

  ///初始化信息埋点
  Future gtInitInfo() async {
    Map<String, String> map = {};
    map['interstitialCount'] = '${await _getInterstitialCount()}';
    map['rewardedCount'] = '${await _getRewardedCount()}';
    map['bannerCount'] = '${await _getBannerCount()}';
    umengEvent(name: 'gt_init_info', map: map);
    debugPrintLog("gtInitInfo", map);
  }

  // ///广告请求
  // void gtAdRequest(String adType, int ritId) {
  //   Map<String, String> map = {};
  //   map['ad_type'] = adType;
  //   map['rit_id'] = ritId.toString();
  //   umengEvent(name: 'gt_ad_request', map: map);
  //   debugPrintLog("gtAdRequest", map);
  // }
  //
  // ///广告返回
  // void gtAdSend(String adType, int ritId, int adCode) {
  //   Map<String, String> map = {};
  //   map['ad_type'] = adType;
  //   map['rit_id'] = ritId.toString();
  //   map['ad_code'] = adCode.toString();
  //   umengEvent(name: 'gt_ad_send', map: map);
  //   debugPrintLog("gtAdSend", map);
  // }

  ///广告位按钮展示
  void gtAdButtonShow(String adType, String adPosition) {
    Map<String, String> map = {};
    map['ad_type'] = adType;
    map['ad_position'] = adPosition;
    umengEvent(name: 'gt_ad_button_show', map: map);
    debugPrintLog("gtAdButtonShow", map);
  }

  ///广告位按钮点击
  void gtAdButtonClick(String adType, String adPosition) {
    Map<String, String> map = {};
    map['ad_type'] = adType;
    map['ad_position'] = adPosition;
    umengEvent(name: 'gt_ad_button_click', map: map);
    debugPrintLog("gtAdButtonClick", map);
  }

  // ///广告展示
  // void gtAdShow(String adType, int ritId, String adPosition, String adPositionType) {
  //   Map<String, String> map = {};
  //   map['ad_type'] = adType;
  //   map['rit_id'] = ritId.toString();
  //   map['ad_position'] = adPosition;
  //   map['ad_position_type'] = adPositionType;
  //   map['rit_scene'] = '0';
  //   map['rit_scene_describe'] = adPosition;
  //   umengEvent(name: 'gt_ad_show', map: map);
  //   debugPrintLog("gtAdShow", map);
  // }
  //
  // ///广告展示完成
  // void gtAdShowEnd(String adType, int ritId, String adPosition, String adPositionType, String result) {
  //   Map<String, String> map = {};
  //   map['ad_type'] = adType;
  //   map['rit_id'] = ritId.toString();
  //   map['ad_position'] = adPosition;
  //   map['ad_position_type'] = adPositionType;
  //   map['result'] = result;
  //   umengEvent(name: 'gt_ad_show_end', map: map);
  //   debugPrintLog("gtAdShowEnd", map);
  // }

  ///新手引导
  void gtGuide(int guideId, String guideName) {
    Map<String, String> map = {};
    map['guide_id'] = guideId.toString();
    map['guide_name'] = guideName;
    umengEvent(name: 'gt_guide', map: map);
    debugPrintLog("gtGuide", map);
  }

  ///升级（分场景）
  void gtPlayLevelUp(int playAflev) {
    Map<String, String> map = {};
    map['type'] = "主人物等级";
    map['play_aflev'] = playAflev.toString();
    umengEvent(name: 'gt_play_levelup', map: map);
    debugPrintLog("gtPlayLevelUp", map);
  }

  ///开始玩法
  /// [isContinue] 0表示是继续玩 1表示不是继续玩
  void gtStartPlay(int gameMode, int isContinue, int level) {
    _time = DateTime.now().millisecondsSinceEpoch;
    Map<String, String> map = {};
    map['play_type'] = _playTypeMap[gameMode]!;
    map['is_continue'] = isContinue.toString();
    map['play_level'] = level.toString();
    umengEvent(name: 'gt_start_play', map: map);
    debugPrintLog("gtStartPlay", map);
  }

  ///结束玩法
  void gtEndPlay(String result, int gameMode, int isContinue, int level) {
    if(_time == null) {
      _time = DateTime.now().millisecondsSinceEpoch;
    }
    var duration = (DateTime.now().millisecondsSinceEpoch - _time!) / 1000;
    Map<String, String> map = {};
    map['play_type'] = _playTypeMap[gameMode]!;
    map['result'] = result;
    map['duration'] = duration.toInt().toString();
    map['is_continue'] = isContinue.toString();
    map['play_level'] = level.toString();
    umengEvent(name: 'gt_end_play', map: map);
    debugPrintLog("gtEndPlay", map);
  }

  ///解锁玩法
  void gtUnlockSystem(SystemType systemType, {int? accessoryId, String? accessoryName}) {
    Map<String, String> map = {};
    map['system_id'] = (_SYSTEM_CODE + systemType.index).toString();
    map['system_name'] = _systemTypeMap[systemType]!;
    if (accessoryId != null) {
      map['accessory_id'] = accessoryId.toString();
    }
    if (accessoryName != null) {
      map['accessory_name'] = accessoryName;
    }
    umengEvent(name: 'gt_unlock_system', map: map);
    debugPrintLog("gtUnlockSystem", map);
  }

  ///获得物品
  void gtGetItem(String method, int itemNum, int itemLeft,
      {ItemType itemType = ItemType.light}) {
    Map<String, String> map = {};
    map['item_id'] = (_ITEM_CODE + itemType.index).toString();
    map['item_name'] = _itemTypeMap[itemType]!;
    map['item_type'] = '消耗型';
    map['method'] = method;
    map['item_num'] = itemNum.toString();
    map['item_left'] = itemLeft.toString();
    umengEvent(name: 'gt_get_item', map: map);
    analyticsEvent(name: 'earn_virtual_currency', map: {'virtual_currency_name': _itemTypeMap[itemType]!, 'value' : '$itemNum'});
    debugPrintLog("gtGetItem", map);
  }

  ///消耗物品
  void gtCostItem(String method, int itemNum, int itemLeft,
      {ItemType itemType = ItemType.light}) {
    Map<String, String> map = {};
    map['item_id'] = (_ITEM_CODE + itemType.index).toString();
    map['item_name'] = _itemTypeMap[itemType]!;
    map['item_type'] = '消耗型';
    map['method'] = method;
    map['item_num'] = itemNum.toString();
    map['item_left'] = itemLeft.toString();
    umengEvent(name: 'gt_cost_item', map: map);
    analyticsEvent(name: 'spend_virtual_currency', map: {'item_name': method, 'virtual_currency_name': _itemTypeMap[itemType]!, 'value' : '$itemNum'});
    debugPrintLog("gtCostItem", map);
  }

  ///获得游戏币
  /// [coinType] 货币类型，例如元宝，绑元，金币，银币等
  void gtGetCoins(String method, int coinNum, int coinLeft,
      {String coinType = "金币"}) {
    Map<String, String> map = {};
    map['coin_type'] = coinType;
    map['method'] = method;
    map['coin_num'] = coinNum.toString();
    map['coin_left'] = coinLeft.toString();
    umengEvent(name: 'gt_get_coins', map: map);
    analyticsEvent(name: 'earn_virtual_currency', map: {'virtual_currency_name': coinType, 'value' : '$coinNum'});
    debugPrintLog("gtGetCoins", map);
  }

  ///消耗游戏币
  void gtCostCoins(String method, int coinNum, int coinLeft,
      {String coinType = "金币"}) {
    Map<String, String> map = {};
    map['coin_type'] = coinType;
    map['method'] = method;
    map['coin_num'] = coinNum.toString();
    map['coin_left'] = coinLeft.toString();
    umengEvent(name: 'gt_cost_coins', map: map);
    analyticsEvent(name: 'spend_virtual_currency', map: {'item_name': method, 'virtual_currency_name': coinType, 'value' : '$coinNum'});
    debugPrintLog("gtCostCoins", map);
  }

  ///获取插屏广告累计观看次数
  Future<int> _getInterstitialCount() async {
    var sp = await SpUtil.instance;
    return sp.getInt(SharedPreferencesKeys.showInterstitialCount) ?? 0;
  }

  ///获取激励广告累计观看次数
  Future<int> _getRewardedCount() async {
    var sp = await SpUtil.instance;
    return sp.getInt(SharedPreferencesKeys.showRewardedCount) ?? 0;
  }

  ///获取激励广告累计观看次数
  Future<int> _getBannerCount() async {
    var sp = await SpUtil.instance;
    return sp.getInt(SharedPreferencesKeys.showBannerCount) ?? 0;
  }

  ///增加插屏广告次数
  Future addInterstitialCount() async {
    await _addCount(SharedPreferencesKeys.showInterstitialCount);
  }

  ///增加激励广告次数
  Future addRewardedCount() async {
    await _addCount(SharedPreferencesKeys.showRewardedCount);
  }

  ///增加Banner广告次数
  Future addBannerCount() async {
    await _addCount(SharedPreferencesKeys.showBannerCount);
  }

  ///对Key的值每次+1
  Future _addCount(String key) async {
    var sp = await SpUtil.instance;
    var count = sp.getInt(key) ?? 0;
    sp.putInt(key, ++count);
  }

  void debugPrintLog(String method, Map map){
    debugPrint("BuriedPoint: method-> $method  map-> ${map.toString()}");
  }
}
