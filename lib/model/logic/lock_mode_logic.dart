import 'dart:async';

import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/bean/lock_mode_bean.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

class LockModeLogic {
  LockModeModel _model;

  LockModeLogic(this._model);

  void initLockModeMap() {
    var _list = [
      LockModeBean(key: 'remind_' + gameStoryList[0].title, level: 4, showNotification: (ctx) => NotificationConfig.instance.showRemindRescuePrincess(ctx)),
      LockModeBean(key: gameStoryList[0].title, level: 9, showNotification: (ctx) => NotificationConfig.instance.showUnlockRescuePrincess(ctx)),
      LockModeBean(key: 'remind_' + gameStoryList[1].title, level: 11, showNotification: (ctx) => NotificationConfig.instance.showRemindHelpLitterSister(ctx)),
      LockModeBean(key: gameStoryList[1].title, level: 16, showNotification: (ctx) => NotificationConfig.instance.showUnlockHelpLitterSister(ctx)),
      LockModeBean(key: 'remind_' + gameStoryList[2].title, level: 31, showNotification: (ctx) => NotificationConfig.instance.showRemindPersonLife(ctx)),
      LockModeBean(key: gameStoryList[2].title, level: 36, showNotification: (ctx) => NotificationConfig.instance.showUnlockPersonLife(ctx)),
      LockModeBean(key: 'remind_' + gameStoryList[3].title, level: 41, showNotification: (ctx) => NotificationConfig.instance.showRemindEscapeFromTheCastle(ctx)),
      LockModeBean(key: gameStoryList[3].title, level: 46, showNotification: (ctx) => NotificationConfig.instance.showUnlockEscapeFromTheCastle(ctx)),
      LockModeBean(key: 'remind_' + LOCK_DETECTIVE, level: 51, showNotification: (ctx) => NotificationConfig.instance.showRemindDetective(ctx)),
      LockModeBean(key: LOCK_DETECTIVE, level: 56, showNotification: (ctx) => NotificationConfig.instance.showUnlockDetective(ctx)),
      LockModeBean(key: 'remind_' + LOCK_BALL, level: 61, showNotification: (ctx) => NotificationConfig.instance.showRemindBall(ctx)),
      LockModeBean(key: LOCK_BALL, level: 66, showNotification: (ctx) => NotificationConfig.instance.showUnlockBall(ctx)),
    ];

    _model.lockModeMap = {};

    _list.forEach((element) => _model.lockModeMap.putIfAbsent(element.key, () => element));
  }

  Future getLockStatusMap() async {
    var sp = await SpUtil.instance;
    int level = sp.getInt(SharedPreferencesKeys.customsPass);

    _model.lockModeMap = _model.lockModeMap.map((key, value) {
      var status = sp.getBool('lock_$key');

      //只有第一次使用过关数来判断解锁情况， 后面直接从sp获取
      if (status == null) {
        status = level >= value.level;
        sp.putBool('lock_$key', status);
      }

      value.status = status;

      return MapEntry(key, value);
    });
  }

  //过关的时候，用来判断是否弹通知
  Future<bool> passLevel(int passLevel) async {
    var sp = await SpUtil.instance;

    var _status = false;

    _model.lockModeMap = _model.lockModeMap.map((key, value) {
      if (!value.status && passLevel >= value.level) {
        //新解锁的
        sp.putBool('lock_$key', true);
        value.status = true;
        _status = true;

        debugPrint('新解锁  $key');
      }
      return MapEntry(key, value);
    });
    _model.refresh();

    return _status;
  }
}
