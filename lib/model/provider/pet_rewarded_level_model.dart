import 'dart:math';

import 'package:bestBrain/dialog/pet_rewarded_level_dialog.dart';
import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/db/provider/pet_rewarded_db_provider.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

///一天可以弹出的最大次数
const int _maxLevelPopUpCount = 3;

///间隔多少关卡并且未看激励广告才弹出
const int _passLevelInterval = 8;

///间隔20分钟才会弹一次
const Map<int, int> _levelListIntervalTime = {0: 30 * 1000, 1: 1 * 60 * 1000, 2: 2 * 60 * 1000, 3: 20 * 60 * 1000};

///宠物激励在哪里弹出的类型
enum PetRewardedPopType {
  levelList,
  passLevel,
}

const String TAG = "PetRewardedLevelModel";

class PetRewardedLevelModel with ChangeNotifier {
  PetRewardedLevelModel(this._context) {
    _adModel = Provider.of<AdMobModel>(_context, listen: false);
    _petModel = Provider.of<PetModel>(_context, listen: false);
  }

  final BuildContext _context;

  AdMobModel _adModel;

  PetModel _petModel;

  PetRewardedDbProvider _dbProvider;

  int _listCount;

  int _passCount;

  ///上一次在关卡列表显示的时间
  int _showDuration;

  ///连续多少个关卡没有看激励广告
  int _continuousLevel;

  ///解锁的鸭子数量
  int _level;

  int get level => _level;

  ///是否查看解锁的鸭子
  bool _isGenerateNewPet = false;

  bool get isGenerateNewPet => _isGenerateNewPet;

  List<String> _petLevelList = [];

  ///表示今日操作的宠物关卡
  List<PetRewardedDbProvider> _dbList = [];

  List<PetRewardedDbProvider> get dbList => _dbList..sort((left, right) => left.sceneLevel.compareTo(right.sceneLevel));

  Future<void> initData() async {
    _dbProvider = PetRewardedDbProvider();

    var spUtil = await SpUtil.instance;
    var curTime = DateTime.now().millisecondsSinceEpoch;
    var isTomorrow = await checkToday(SharedPreferencesKeys.petRewardPopTime, curTime);
    var isFirstInit = spUtil.getBool(SharedPreferencesKeys.petFirstInit) ?? true;
    var isDbFirstInit = spUtil.getBool(SharedPreferencesKeys.petDbFirstInit) ?? true;
    debugPrint("$TAG + isTomorrow --> $isTomorrow isFirstInit --> $isFirstInit");
    await _uploadStatisticsData(isTomorrow);

    if (isDbFirstInit) {
      await _initDBData();
      spUtil.putBool(SharedPreferencesKeys.petDbFirstInit, false);
    }

    if (isTomorrow || isFirstInit) {
      spUtil.putInt(SharedPreferencesKeys.petRewardPopTime, curTime);
      spUtil.putInt(SharedPreferencesKeys.petRewardListCount, 0);
      spUtil.putInt(SharedPreferencesKeys.petRewardPassCount, 0);
      spUtil.putInt(SharedPreferencesKeys.petRewardLevelListPopTime, curTime);
      spUtil.putInt(SharedPreferencesKeys.petRewardPassLevelCount, 0);
      spUtil.putBool(SharedPreferencesKeys.petFirstInit, false);
      spUtil.putStringList(SharedPreferencesKeys.petRewardedLevelList, []);
    }

    _listCount = spUtil.getInt(SharedPreferencesKeys.petRewardListCount) ?? 0;
    _passCount = spUtil.getInt(SharedPreferencesKeys.petRewardPassCount) ?? 0;
    _showDuration = spUtil.getInt(SharedPreferencesKeys.petRewardLevelListPopTime) ?? curTime;
    _continuousLevel = spUtil.getInt(SharedPreferencesKeys.petRewardPassLevelCount) ?? 0;
    _level = spUtil.getInt(SharedPreferencesKeys.petRewardedLevel) ?? 0;
    _petLevelList = spUtil.getStringList(SharedPreferencesKeys.petRewardedLevelList) ?? [];
    _generateTodayLevelList();

    debugPrint(
        "$TAG +  _listCount --> $_listCount _passCount --> $_passCount _showDuration --> $_showDuration _continuousLevel--> $_continuousLevel");
  }

  ///显示激励弹窗
  Future<bool> showRewardedDialog(BuildContext context,
      {@required PetRewardedPopType type, bool replace = false}) async {
    bool canPop;
    int count;

    if (type == PetRewardedPopType.levelList) {
      canPop = await _canPopUpInLevelList();
      if (canPop) {
        count = _maxLevelPopUpCount - _listCount - _passCount;
        await _saveLevelListConfiguration();
      }
    } else if (type == PetRewardedPopType.passLevel) {
      _continuousLevel++;
      canPop = await _canPopUpInPassLevel();
      if (canPop) {
        count = _maxLevelPopUpCount - _listCount - _passCount;
        await _savePassLevelConfiguration();
      }
    }
    debugPrint("$TAG +  canPop --> $canPop");

    if (!canPop) {
      return false;
    } else {
      var b = await showPetRewardedLevelDialog(context, _getPetLevelBean(), replace: replace, count: count);
      debugPrint("$TAG + b --> $b");
      return b;
    }
  }

  Future passPetLevel(String petName) async {
    var spUtil = await SpUtil.instance;
    _level++;
    spUtil.putInt(SharedPreferencesKeys.petRewardedLevel, _level);
    _isGenerateNewPet = true;

    updatePetLevelDb(petName, 1);
  }

  void lookNewPet() {
    if (_isGenerateNewPet) {
      _isGenerateNewPet = false;
    }
  }

  Future _uploadStatisticsData(bool isUpload) async {
    if (isUpload) {
      var spUtil = await SpUtil.instance;
      var listCount = spUtil.getInt(SharedPreferencesKeys.petRewardListCount) ?? 0;
      var passCount = spUtil.getInt(SharedPreferencesKeys.petRewardPassCount) ?? 0;
      umengEvent(
          name: "pet_show_rewarded_level",
          map: {"levelListCount": "$listCount", "passLevelCount": "$passCount", 'level': '$_level'});
    }
  }

  ///能否在关卡列表弹出
  Future<bool> _canPopUpInLevelList() async {
    return (_listCount + _passCount < _maxLevelPopUpCount) &&
        _isNotInterval() &&
        _level <= petRewardedList.length &&
        _adModel.isRewarded &&
        _petModel.isComplete && _getPetLevelBean() != null &&
        await isLock();
  }

  ///能否在通过关卡时弹出
  Future<bool> _canPopUpInPassLevel() async {
    return (_passCount + _listCount < _maxLevelPopUpCount) &&
        _continuousLevel >= _passLevelInterval &&
        _level <= petRewardedList.length &&
        _adModel.isRewarded &&
        _petModel.isComplete && _getPetLevelBean() != null &&
        await isLock();
  }

  Future<void> _saveLevelListConfiguration() async {
    var curTime = DateTime.now().millisecondsSinceEpoch;
    debugPrint("$TAG +  _saveLevelListConfiguration curTime --> $curTime");
    _showDuration = curTime;
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.petRewardLevelListPopTime, curTime);
    spUtil.putInt(SharedPreferencesKeys.petRewardPopTime, curTime);
    _listCount++;
    _saveData();
  }

  Future<void> _savePassLevelConfiguration() async {
    debugPrint("_savePassLevelConfiguration");
    _continuousLevel = 0;
    _passCount++;
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.petRewardPopTime, DateTime.now().millisecondsSinceEpoch);
    _saveData();
  }

  ///是否不在间隔时间内
  bool _isNotInterval() {
    var time = DateTime.now().millisecondsSinceEpoch;
    debugPrint("$TAG +  time --> $time   _showDuration --> $_showDuration");
    return time - _showDuration > _levelListIntervalTime[_listCount];
  }

  ///激励视频后重置计数
  void rewardedResetCount(int gameMode) {
    if (gameMode == normalMode || gameMode == storyMode) {
      _continuousLevel = 0;
    }
  }

  Future<void> _saveData() async {
    debugPrint("$TAG +  _saveData");
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.petRewardListCount, _listCount);
    spUtil.putInt(SharedPreferencesKeys.petRewardPassCount, _passCount);
    spUtil.putInt(SharedPreferencesKeys.petRewardPassLevelCount, _continuousLevel);
  }

  ///获取今天的关卡列表
  void _generateTodayLevelList() async {
    //如果今天已经生成关卡列表，就继续今天的。
    if (_petLevelList.isNotEmpty) {
      final unlockCount = await _getUnlockLevel();
      for (var i = 0; i < _petLevelList.length; i++) {
        var provider = await _dbProvider.queryPetLevel(_petLevelList[i]);
        if (provider.petStatus != 1) {
          provider.sceneLevel = (unlockCount * 2) + (i + 1) * 2;
        }
        _dbList.add(provider);
      }
    } else {
      //从数据库中重新拿
      List<PetRewardedDbProvider> filterList = [];
      List<PetRewardedDbProvider> list = await _dbProvider.queryPetLevelList();
      filterList = list.where((element) => element.petStatus != 1).toList();

      ///获取已解锁数量
      final unlockCount = await _getUnlockLevel();

      if (filterList.length >= 3) {
        _dbList = filterList.take(3).toList();
      } else {
        _dbList = filterList;
      }
      if (_dbList.isNotEmpty) {
        for (var i = 0; i < _dbList.length; i++) {
          _dbList[i].sceneLevel = (unlockCount * 2) + (i + 1) * 2;
          _petLevelList.add(_dbList[i].petName);
        }
      }
      //拿到后保存起来
      var spUtil = await SpUtil.instance;
      spUtil.putStringList(SharedPreferencesKeys.petRewardedLevelList, _petLevelList);
    }
    notifyListeners();
  }

  ///随机抽取一道题目
  PetRewardedLevelBean _getPetLevelBean() {
    if (_dbList.isEmpty) return null;

    for (var dbLevel in _dbList) {
      if (dbLevel.petStatus != 1) {
        return petRewardedList.firstWhere((element) => element.petName == dbLevel.petName, orElse: ()=> null);
      }
    }
    return null;
  }

  void updatePetLevelDb(String petName, int status) async{
    var firstWhere = getPetDbProvider(petName);
    firstWhere.petStatus = status;
    await _dbProvider.addPetLevel(petName, status);
  }

  int getLevelIndex(String petName) {
    return petRewardedList.indexWhere((element) => element.petName == petName);
  }

  PetRewardedLevelBean getPetBean(String petName) {
    return petRewardedList.firstWhere((element) => element.petName == petName, orElse: ()=> null);
  }

  PetRewardedDbProvider getPetDbProvider(String petName) {
    return _dbList.firstWhere((element) => element.petName == petName, orElse: () => null);
  }

  Future _initDBData() async {
    for (var petLevel in petRewardedList) {
      await _dbProvider.addPetLevel(petLevel.petName, -1);
    }
  }

  ///获取场景等级
  Future<int> getSceneLevel() async {
    var sp = await SpUtil.instance;
    return sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
  }

  ///当前显示最近一个关卡需要的场景等级。 场景是20关， 关卡是10关，
  ///表示场景为2级时解锁第1个关卡，场景为4级时解锁第2个关卡
  Future<int> _getUnlockSceneLevel() async {
    var level = min((await _getUnlockLevel()) * 2 + 2, 20);
    debugPrint('getUnlockSceneLevel --> $level');
    return level;
  }

  ///获取当前已解锁的等级
  Future<int> _getUnlockLevel() async {
    List<PetRewardedDbProvider> list = await _dbProvider.queryPetLevelList();
    return list.where((element) => element.petStatus == 1).length;
  }

  ///表示该关卡是否达到解锁条件
  ///解锁条件为 场景 > 关卡数 * 2 + 2
  Future<bool> isLock() async {
    var sceneLevel = await getSceneLevel();
    var unlockSceneLevel = await _getUnlockSceneLevel();
    return  sceneLevel >= unlockSceneLevel;
  }

  bool get isAllChallengePass => _dbList.isEmpty;
}
