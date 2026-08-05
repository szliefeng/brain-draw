import 'dart:async';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/erase_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/switch_mode_interface.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class MultiModeHelper {
  ///是否是多种模式混合
  bool _isMultiMode = false;

  bool get isMultiMode => _isMultiMode;

  ///进度条
  int _schedule = 0;

  int get schedule => _schedule;

  ///多模式Bean
late   GameMultiModeBean? gameMultiBean;

  bool get isPassAll => _schedule >= gameMultiBean!.list!.length - 1;

  BaseGameBean get baseBean => gameMultiBean!.list![_schedule];

late   Timer _timer;

  bool addSchedule(SwitchModeInterface modeImpl, {bool isDelay = false}) {
    if (!_isMultiMode || isPassAll) {
      return false;
    }
    if (isDelay) {
      _timer = Timer(1400.milliseconds, () {
        _schedule ++;
        final bean = gameMultiBean!.list![_schedule];
        modeImpl.switchMode(bean);
      });
    } else {
      _schedule ++;
      final bean = gameMultiBean!.list![_schedule];
      modeImpl.switchMode(bean);
    }
    
    return true;
  }
  
  void initData(bool isMulti, {GameMultiModeBean? bean}) {
    if (isMulti) {
      gameMultiBean = bean;
      _schedule = 0;
      _isMultiMode = true;
    } else {
      gameMultiBean = null;
      _schedule = 0;
      _isMultiMode = false;
    }
  }

  void dispose() {
    _timer?.cancel();
  }
}
