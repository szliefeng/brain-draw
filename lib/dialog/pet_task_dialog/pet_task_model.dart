import 'dart:async';

import 'package:bestBrain/model/bean/pet_task_bean.dart';
import 'package:bestBrain/model/db/provider/pet_task_db_provider.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class PetTaskModel with ChangeNotifier {

  List<PetTaskDbProvider> _familyTask;

  List<PetTaskDbProvider> _specialTask;

  PetTaskDbProvider _db;

  BuildContext _context;

  PetTaskModel(BuildContext context) {
    this._context = context;
    _initData();
  }

  void _initData() async {
    final taskList = [
      PetTaskBean(taskName: "clean", taskTitle: "Clean up", taskImage: "assets/images/task_clean.png", time: Duration(hours: 2), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "pack_clothes", taskTitle: "Pack clothes", taskImage: "assets/images/task_clothes.png", time: Duration(minutes: 30), rewardCoin: 5, type: 1),
      PetTaskBean(taskName: "bathtub", taskTitle: "Clean the bathtub", taskImage: "assets/images/task_bathtub.png", time: Duration(hours: 1), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "find_clothes", taskTitle: "Find clothes", taskImage: "assets/images/task_find_clothes.png", time: Duration(minutes: 15), rewardCoin: 5, type: 1),
      PetTaskBean(taskName: "toilet", taskTitle: "Wash the toilet", taskImage: "assets/images/task_toilet.png", time: Duration(hours: 6), rewardCoin: 10, type: 1),
      PetTaskBean(taskName: "buy_broom", taskTitle: "Buy broom", taskImage: "assets/images/task_buy_broom.png", time: Duration(hours: 8), rewardCoin: 10, type: 1),

      PetTaskBean(taskName: "learn", taskTitle: "Guide the duckling to learn", taskImage: "assets/image/task_learn", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 15, type: 2),
      PetTaskBean(taskName: "exercise", taskTitle: "Guide the duckling exercise", taskImage: "assets/image/task_exercise", time: Duration(hours: 10), rewardLight: 1, rewardCoin: 10, type: 2),
      PetTaskBean(taskName: "games", taskTitle: "Organize Duck Games", taskImage: "assets/image/task_games", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 20, type: 2),
      PetTaskBean(taskName: "dinner", taskTitle: "Organize a duck dinner", taskImage: "assets/image/task_dinner", time: Duration(hours: 10), rewardLight: 1, rewardCoin: 10, type: 2),
      PetTaskBean(taskName: "tour", taskTitle: "Organize duck tour", taskImage: "assets/image/task_tour", time: Duration(hours: 24), rewardLight: 1, rewardCoin: 15, type: 2),
    ];
    _db = PetTaskDbProvider();

    await _initDb(taskList);

  }

  Future _initDb(List<PetTaskBean> taskList) async {
    var sp = await SpUtil.instance;
    var isInit = sp.getBool('init_pet_task') ?? false;
    if (!isInit) {
      for (var task in taskList) {
        await _db.addTaskRecord(task.taskName, 0, task.type, null, 0);
      }
    }
    final dbList = await _db.queryTaskList();
    _familyTask = dbList.where((element) => element.type == 1).toList();
    _specialTask = dbList.where((element) => element.type == 2).toList();
  }

  ///开始一个任务
  void startTask(PetTaskDbProvider bean) {
    var nowData = DateTime.now().millisecond;
    _db.addTaskRecord(bean.taskName, 0, bean.type, nowData.toString(), 1);
  }

  ///结束一个任务
  void endTask(PetTaskDbProvider bean) {
    _db.addTaskRecord(bean.taskName, 1, bean.type, null, 0);
  }
}