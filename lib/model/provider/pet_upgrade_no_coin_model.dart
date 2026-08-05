import 'package:bestBrain/dialog/upgrade_no_coin_dialog.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

///没有金币的弹窗可以弹出的最大次数
const int _maxNoCoinDialogPopUpCount = 3;

///间隔时间才会弹一次
const Map<int, int> _intervalTime = {
  0: 30 * 1000,
  1: 1 * 60 * 1000,
  2: 2 * 60 * 1000,
  3: 20 * 60 * 1000
};

const String TAG = "PetUpgradeNoCoinModel";

class PetUpgradeNoCoinModel with ChangeNotifier {
  ///弹出次数
late   int _popCount;

  ///上一次弹出的时间
late   int _showDuration;


  Future<void> initData() async {
    var spUtil = await SpUtil.instance;
    var curTime = DateTime.now().millisecondsSinceEpoch;
    var isTomorrow = await checkToday(SharedPreferencesKeys.upgradeNoCoinPopTime, curTime);
    var isFirstInit = spUtil.getBool(SharedPreferencesKeys.upgradeNoCoinFirstInit) ?? true;
    debugPrint("$TAG + isTomorrow --> $isTomorrow isFirstInit --> $isFirstInit");
    await _uploadStatisticsData(isTomorrow);

    if (isTomorrow || isFirstInit) {
      spUtil.putInt(SharedPreferencesKeys.upgradeNoCoinPopTime, curTime);
      spUtil.putInt(SharedPreferencesKeys.upgradeNoCoinPopTime, curTime);
      spUtil.putInt(SharedPreferencesKeys.upgradeNoCoinCount, 0);
      spUtil.putBool(SharedPreferencesKeys.upgradeNoCoinFirstInit, false);
    }
    _popCount = spUtil.getInt(SharedPreferencesKeys.upgradeNoCoinCount) ?? 0;
    _showDuration = spUtil.getInt(SharedPreferencesKeys.upgradeNoCoinPopTime) ?? curTime;
    debugPrint("$TAG +  _listCount --> $_popCount  _showDuration --> $_showDuration");
  }

  Future _uploadStatisticsData(bool isUpload) async {
    if (isUpload) {
      var spUtil = await SpUtil.instance;
      var popCount = spUtil.getInt(SharedPreferencesKeys.upgradeNoCoinCount) ?? 0;
      umengEvent(name: "upgrade_no_coin_show", map: {"popCount": "$popCount"});
    }
  }

  ///显示激励弹窗
  Future<bool> showNoCoinDialog(BuildContext context) async {
    bool canPop = _canPopUpInLevelList(context);
    debugPrint("$TAG +  canPop --> $canPop");
    if (!canPop) {
      return false;
    } else {
      await showUpgradeNoCoinDialog(context, count: _maxNoCoinDialogPopUpCount - _popCount);
      await _saveConfiguration();
      return true;
    }
  }

  ///能否弹出
  bool _canPopUpInLevelList(BuildContext context) {
    var adModel = Provider.of<AdMobModel>(context, listen: false);
    return (_popCount < _maxNoCoinDialogPopUpCount) && _isNotInterval() && adModel.isRewarded;
  }

  Future<void> _saveConfiguration() async {
    var curTime = DateTime.now().millisecondsSinceEpoch;
    _showDuration = curTime;
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.upgradeNoCoinPopTime, curTime);
    _popCount++;
    _saveData();
  }

  ///是否不在间隔时间内
  bool _isNotInterval() {
    var time = DateTime.now().millisecondsSinceEpoch;
    debugPrint("$TAG +  time --> $time   _showDuration --> $_showDuration");
    return time - _showDuration > _intervalTime[_popCount]!;
  }

  Future<void> _saveData() async {
    debugPrint("$TAG +  _saveData --> _popCount : $_popCount");
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.upgradeNoCoinCount, _popCount);
  }
}
