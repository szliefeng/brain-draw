import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:oktoast/oktoast.dart';

class HomeDetectiveLogic {
  HomeDetectiveModel _model;

  int _customsPass;
  GameDetectiveBean _gameDetectiveBean;

  HomeDetectiveLogic(this._model);

  Future getData() async {
    var sp = await SpUtil.instance;
    _customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;
    if (_customsPass >= gameDetectiveList.length) {
      //通关
      _completeAll(refresh: false);
      return;
    }

    _gameDetectiveBean = gameDetectiveList[_customsPass];

    _model.taskTitle = S.of(_model.context).task;
    _model.taskDesc = _gameDetectiveBean.title.value;
    _model.isApproved = false;
  }

  void _completeAll({bool refresh = true}) {
    _model.taskTitle = S.of(_model.context).no_task;
    _model.taskDesc = S.of(_model.context).no_task_desc;
    _model.photoImage = null;
    _model.isApproved = false;

    if(refresh) _model.refresh();
  }

  //判断是否改变
  void checkChange() async {
    if (_customsPass == null) return;

    var sp = await SpUtil.instance;
    var customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;

    if (_customsPass != customsPass) {
      //发生了改变

      _customsPass = customsPass;
      _model.isApproved = true;
      _model.photoImage = _gameDetectiveBean.answerImage;
      _model.showGo = false;
      _model.refresh();


      String nextTaskTitle;
      String nextTaskDesc;

      if (customsPass <= gameDetectiveList.length - 1) {
        var nextDetectiveBean = gameDetectiveList[customsPass];
        nextTaskTitle = S.of(_model.context).task;
        nextTaskDesc = nextDetectiveBean.title.value;
      } else {
        nextTaskTitle = S.of(_model.context).no_task;
        nextTaskDesc = S.of(_model.context).no_task_desc;
      }

      await PageConfig.instance.startDetectiveChangeTaskPage(
        _model.context,
        currentTaskTitle: S.of(_model.context).task,
        currentTaskDesc: _gameDetectiveBean.title.value,
        currentPhotoImage: _gameDetectiveBean.answerImage,
        nextTaskTitle: nextTaskTitle,
        nextTaskDesc: nextTaskDesc,
      );

      _model.isApproved = false;
      _model.photoImage = null;
      _model.showGo = true;

      if (customsPass > gameDetectiveList.length - 1) {
        _completeAll();
        return;
      }

      _gameDetectiveBean = gameDetectiveList[customsPass];
      _model.taskTitle = S.of(_model.context).task;
      _model.taskDesc = _gameDetectiveBean.title.value;

      _model.refresh();
    }
  }

  void startDetective() {
    if (_customsPass == null || !_model.showGo) return;
    if (_customsPass > gameDetectiveList.length - 1) {
      showToast('打开通关弹框');
      return;
    }

    MusicPlayUtil.playButtonMusic(_model.context);
    PageConfig.instance.startDetectivePage(_model.context, level: _customsPass);
  }

  void dispose() {
  }
}
