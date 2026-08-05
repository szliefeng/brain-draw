import 'dart:async';
import 'dart:io';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/pet_task_bean.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/local_notifications_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class PetTaskModel with ChangeNotifier {
  List<PetTaskDbProvider> _familyTask = [];

  List<PetTaskDbProvider> get familyTask => _familyTask;

  List<PetTaskDbProvider> _specialTask = [];

  List<PetTaskDbProvider> get specialTask => _specialTask;

late   PetTaskDbProvider _db;

  BuildContext? _context;

late   List<PetTaskBean> _taskList;

  int _notfiId = 0;

  List<String> _specialFamilyList = ['buy_groceries', 'cook'];

  void setContext(BuildContext context) async {
    if (this._context == null) {
      this._context = context;
      initData(_context!);

      _db = PetTaskDbProvider();
      await LocalNotificationsUtils.instance.initNotifications(_context!);

      await _initDb(_taskList);
      await _startCountdownNotice(isEnterApp: true);
    }
  }

  void initData(BuildContext context) {
    _taskList?.clear();
    _taskList = [
      PetTaskBean(taskName: "clean", taskTitle: S.of(context).cleanUp, taskImage: "assets/images/task_clean.png", time: Duration(hours: 2), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "pack_clothes", taskTitle: S.of(context).packClothes, taskImage: "assets/images/task_clothes.png", time: Duration(minutes: 30), rewardCoin: 5, type: 1),
      PetTaskBean(taskName: "bathtub", taskTitle: S.of(context).cleanTheBathtub, taskImage: "assets/images/task_bathtub.png", time: Duration(hours: 1), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "buy_groceries", taskTitle: S.of(context).buyGroceries, taskImage: "assets/images/task_buy_groceries.png", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 20, type: 1),
      PetTaskBean(taskName: "find_clothes", taskTitle: S.of(context).findClothes, taskImage: "assets/images/task_find_clothes.png", time: Duration(minutes: 15), rewardCoin: 5, type: 1),
      PetTaskBean(taskName: "toilet", taskTitle: S.of(context).washTheToilet, taskImage: "assets/images/task_toilet.png", time: Duration(hours: 6), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "buy_broom", taskTitle: S.of(context).buyBroom, taskImage: "assets/images/task_buy_broom.png", time: Duration(hours: 8), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "cook", taskTitle: S.of(context).cookAMeal, taskImage: "assets/images/task_cook.png", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 20, type: 1),

      PetTaskBean(taskName: "learn", taskTitle: S.of(context).guideTheDucklingToLearn, taskImage: "assets/images/task_learn.png", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 15, type: 2),
      PetTaskBean(taskName: "exercise", taskTitle: S.of(context).guideTheDucklingExercise, taskImage: "assets/images/task_exercise.png", time: Duration(hours: 10), rewardLight: 1, rewardCoin: 10, type: 2),
      PetTaskBean(taskName: "games", taskTitle: S.of(context).organizeDuckGames, taskImage: "assets/images/task_games.png", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 20, type: 2),
      PetTaskBean(taskName: "dinner", taskTitle: S.of(context).organizeADuckDinner, taskImage: "assets/images/task_dinner.png", time: Duration(hours: 10), rewardLight: 1, rewardCoin: 10, type: 2),
      PetTaskBean(taskName: "tour", taskTitle: S.of(context).organizeDuckTour, taskImage: "assets/images/task_tour.png", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 15, type: 2),
    ];
    // _taskList = [
    //   PetTaskBean(taskName: "clean", taskTitle: S.of(context).cleanUp, taskImage: "assets/images/task_clean.png", time: 10.seconds, rewardCoin: 10, type: 1),
    //   PetTaskBean(taskName: "pack_clothes", taskTitle: S.of(context).packClothes, taskImage: "assets/images/task_clothes.png", time: 10.seconds, rewardCoin: 5, type: 1),
    //   PetTaskBean(taskName: "bathtub", taskTitle: S.of(context).cleanTheBathtub, taskImage: "assets/images/task_bathtub.png", time: 10.seconds, rewardCoin: 10, type: 1),
    //   PetTaskBean(taskName: "buy_groceries", taskTitle: S.of(context).buyGroceries, taskImage: "assets/images/task_buy_groceries.png", time: 10.seconds, rewardLight: 1, rewardCoin: 20, type: 1),
    //   PetTaskBean(taskName: "find_clothes", taskTitle: S.of(context).findClothes, taskImage: "assets/images/task_find_clothes.png", time: 10.seconds, rewardCoin: 5, type: 1),
    //   PetTaskBean(taskName: "toilet", taskTitle: S.of(context).washTheToilet, taskImage: "assets/images/task_toilet.png", time: 10.seconds, rewardCoin: 10, type: 1),
    //   PetTaskBean(taskName: "buy_broom", taskTitle: S.of(context).buyBroom, taskImage: "assets/images/task_buy_broom.png", time: 10.seconds, rewardCoin: 10, type: 1),
    //   PetTaskBean(taskName: "cook", taskTitle: S.of(context).cookAMeal, taskImage: "assets/images/task_cook.png", time: 10.seconds, rewardLight: 1, rewardCoin: 20, type: 1),
    //
    //   PetTaskBean(taskName: "learn", taskTitle: S.of(context).guideTheDucklingToLearn, taskImage: "assets/images/task_learn.png", time: 10.seconds, rewardLight: 1, rewardCoin: 15, type: 2),
    //   PetTaskBean(taskName: "exercise", taskTitle: S.of(context).guideTheDucklingExercise, taskImage: "assets/images/task_exercise.png", time: 10.seconds, rewardLight: 1, rewardCoin: 10, type: 2),
    //   PetTaskBean(taskName: "games", taskTitle: S.of(context).organizeDuckGames, taskImage: "assets/images/task_games.png", time: 10.seconds, rewardLight: 1, rewardCoin: 20, type: 2),
    //   PetTaskBean(taskName: "dinner", taskTitle: S.of(context).organizeADuckDinner, taskImage: "assets/images/task_dinner.png", time: 10.seconds, rewardLight: 1, rewardCoin: 10, type: 2),
    //   PetTaskBean(taskName: "tour", taskTitle: S.of(context).organizeDuckTour, taskImage: "assets/images/task_tour.png", time: 10.seconds, rewardLight: 1, rewardCoin: 15, type: 2),
    // ];
  }

  Future _initDb(List<PetTaskBean> taskList) async {
    debugPrint('_initDb');
    var sp = await SpUtil.instance;
    if (!(sp.getBool('init_pet_task') ?? false)) {
      for (var task in taskList) {
        await _db.addTaskRecord(task.taskName!, 0, task.type!, "", 0, task.time!.inMilliseconds.toString());
      }
      sp.putBool('init_pet_task', true);
    } else if (!(sp.getBool('init_pet_task_1') ?? false)) {
      await _db.addTaskRecord('buy_groceries', 0, 1, "", 0, Duration(hours: 24).inMilliseconds.toString());
      await _db.addTaskRecord('cook', 0, 1, "", 0, Duration(hours: 24).inMilliseconds.toString());
      sp.putBool('init_pet_task_1', true);
    }

    await _updateList();
    notifyListeners();
  }

  ///开始一个任务
  Future startTask(PetTaskDbProvider bean, {int? defaultIntervalTime}) async {
    if (Platform.isIOS) {
      await LocalNotificationsUtils.instance.iosRequestPermission();
    }
    umengEvent(name: 'start_pet_task', label: '${bean.taskName}');
    var intervalTime;
    if (bean.finishCount == 0) {
      intervalTime = defaultIntervalTime;
    } else {
      intervalTime = _getIntervalTime(bean.finishCount, bean.taskName);
    }

    var nowData = DateTime.now().millisecondsSinceEpoch;
    await _db.addTaskRecord(bean.taskName, 0, bean.type, nowData.toString(), 1, intervalTime.toString());
    if (bean.type == 1) {
      var indexWhere = _familyTask.indexWhere((element) => element.taskName == bean.taskName);
      _familyTask[indexWhere].time = nowData.toString();
      _familyTask[indexWhere].status = 1;
      _familyTask[indexWhere].intervalTime = intervalTime.toString();
    } else {
      var indexWhere = _specialTask.indexWhere((element) => element.taskName == bean.taskName);
      _specialTask[indexWhere].time = nowData.toString();
      _specialTask[indexWhere].status = 1;
      _specialTask[indexWhere].intervalTime = intervalTime.toString();
    }
    notifyListeners();
    await _startCountdownNotice();
  }

  ///结束一个任务
  Future endTask(PetTaskDbProvider bean) async {
    await _db.addTaskRecord(bean.taskName, 1, bean.type, "", 0, "");
    await _updateList();
    await _startCountdownNotice();
  }

  PetTaskBean getPetTaskBean(String taskName) {
    return _taskList.firstWhere((element) => element.taskName == taskName, orElse: () => _taskList[0]);
  }

  ///刷新列表
  Future _updateList() async {
    debugPrint('_updateList');
    final dbList = await _db.queryTaskList();
    ///这里主要是保证特殊家庭关卡只能有一个在上面。
    final familys = dbList!.where!((element) => element.type == 1).toList();
    debugPrint('familys length ${familys.length}');
    bool isInclude = false;
    _familyTask.clear();
    for (var bean in familys) {
      if (_specialFamilyList.contains(bean.taskName)) {
          if (isInclude) continue;
          _familyTask.add(bean);
          isInclude = true;
      } else {
        _familyTask.add(bean);
      }
      if (_familyTask.length == 3) break;
    }
    debugPrint('_familyTask length ${_familyTask.length}');

    _specialTask = dbList!.where!((element) => element.type == 2).take(3).toList();
  }

  int _getIntervalTime(int finishCount, String taskName) {
    if (_specialFamilyList.contains(taskName)) {
      // return 20000;
      return 12.hours.inMilliseconds;
    }

    // return 10000;

    switch (finishCount % 3) {
      case 1:
        return 30.minutes.inMilliseconds;
        break;
      case 2:
        return 1.hours.inMilliseconds;
        break;
      case 0:
        return 6.hours.inMilliseconds;
        break;
      default:
        return 1.hours.inMilliseconds;
    }
  }

  ///开始倒计时通知
  Future _startCountdownNotice({bool isEnterApp = false}) async {
    //开始前取消所有的通知
    await LocalNotificationsUtils.instance.cancelAllNotifications();

    var list = await _db.queryTaskList();
    var nowData = DateTime.now().millisecondsSinceEpoch;
    for (var bean in list!) {
      if (bean.status == 1) {
        //表示当前正在倒计时
        final endTime = int.tryParse(bean.time)! + int.tryParse(bean.intervalTime)!;
        final difference = endTime - nowData;
        if (difference > 0) {
          //表示倒计时未结束，此时倒计时创建通知。
          await LocalNotificationsUtils.instance.showZonedScheduleNotification(_notfiId, difference, _context!, getPetTaskBean(bean.taskName).taskTitle!);
        } else {
          if (isEnterApp && Platform.isAndroid) {
            await LocalNotificationsUtils.instance.showNotification(_notfiId, getPetTaskBean(bean.taskName).taskTitle!, _context!);
          }
        }
        _notfiId ++;
      }
    }
  }
}
