import 'dart:async';

import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/bean/lock_mode_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

class LockModeLogic {
  LockModeModel _model;

  LockModeLogic(this._model);

  void initLockModeMap() {
    var _list = [
      LockModeBean(key: 'the_christmas_festival', level: 0, status: true),
      LockModeBean(key: 'remind_' + 'rescue_princess', level: 5, showNotification: (onNext) => NotificationConfig.instance.showRemindRescuePrincess(_model.context!)),
      LockModeBean(key: 'rescue_princess', level: 9, showNotification: (onNext) => NotificationConfig.instance.showUnlockRescuePrincess(_model.context!,onNext: onNext)),
      LockModeBean(key: 'remind_' + 'help_little_sister', level: 11, showNotification: (onNext) => NotificationConfig.instance.showRemindHelpLitterSister(_model.context!)),
      LockModeBean(key: 'help_little_sister', level: 16, showNotification: (onNext) => NotificationConfig.instance.showUnlockHelpLitterSister(_model.context!,onNext: onNext)),
      LockModeBean(key: 'remind_' + 'survival_on_a_Deserted_Island', level: 21, showNotification: (onNext) => NotificationConfig.instance.showRemindDesertedIsland(_model.context!)),
      LockModeBean(key: 'survival_on_a_Deserted_Island', level: 26, showNotification: (onNext) => NotificationConfig.instance.showUnlockDesertedIsland(_model.context!,onNext: onNext)),
      LockModeBean(key: 'remind_' + 'person_life', level: 31, showNotification: (onNext) => NotificationConfig.instance.showRemindPersonLife(_model.context!)),
      LockModeBean(key: 'person_life', level: 36, showNotification: (onNext) => NotificationConfig.instance.showUnlockPersonLife(_model.context!,onNext: onNext)),
      LockModeBean(key: 'remind_' + 'escape_from_the_castle', level: 41, showNotification: (onNext) => NotificationConfig.instance.showRemindEscapeFromTheCastle(_model.context!)),
      LockModeBean(key: 'escape_from_the_castle', level: 46, showNotification: (onNext) => NotificationConfig.instance.showUnlockEscapeFromTheCastle(_model.context!,onNext: onNext)),
      LockModeBean(key: 'remind_' + LOCK_DETECTIVE, level: 51, showNotification: (onNext) => NotificationConfig.instance.showRemindDetective(_model.context!)),
      LockModeBean(key: LOCK_DETECTIVE, level: 56, showNotification: (onNext) => NotificationConfig.instance.showUnlockDetective(_model.context!,onNext: onNext)),
    ];

    _list.forEach((item) => item.level += lockModeAddLevel);

    _model.lockModeMap = {};

    _list.forEach((element) => _model.lockModeMap.putIfAbsent(element.key, () => element));
  }

  Future getLockStatusMap() async {
    var sp = await SpUtil.instance;
    int level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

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
  Future<bool> passLevel(int passLevel,{VoidCallback? onNext}) async {
    var sp = await SpUtil.instance;

    var _status = false;

    _model.lockModeMap = _model.lockModeMap.map((key, value) {
      if (!value.status && passLevel >= value.level) {
        //新解锁的
        sp.putBool('lock_$key', true);
        value.status = true;
        _status = true;

        debugPrint('新解锁  $key');
        value.showNotification?.call(onNext!);
      }
      return MapEntry(key, value);
    });
    _model.refresh();

    return _status;
  }
}
