import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/pass_all_dialog/pass_all_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/build_text.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';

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

    _model.buildTaskTitle = BuildText(() => S.current.task);
    _model.buildTaskDesc = _gameDetectiveBean.title;
    _model.isApproved = false;
  }

  void _completeAll({bool refresh = true}) {
    _model.buildTaskTitle = BuildText(() => S.current.no_task);
    _model.buildTaskDesc = BuildText(() => S.current.no_task_desc);
    _model.photoImage = R.assetsImagesIcPassAll;
    _model.peopleSvgPath = null;
    _model.isApproved = false;
    _gameDetectiveBean = null;

    if (refresh) _model.refresh();
  }

  //判断是否改变
  void checkChange() async {
    if (_customsPass == null) return;

    var sp = await SpUtil.instance;
    var customsPass = sp.getInt(SharedPreferencesKeys.detectiveCustomsPass) ?? 0;

    if (_customsPass != customsPass) {
      //发生了改变

      //当前案件已批准
      _customsPass = customsPass;
      _model.isApproved = true;
      _model.photoImage = null;
      _model.peopleSvgPath = _gameDetectiveBean?.answerImage;
      _model.showGo = false;
      _model.refresh();

      //获取下一个案件的信息
      String nextTaskTitle;
      String nextTaskDesc;
      String nextPhotoImage;

      if (customsPass <= gameDetectiveList.length - 1) {
        var nextDetectiveBean = gameDetectiveList[customsPass];
        nextTaskTitle = S.of(_model.context).task;
        nextTaskDesc = nextDetectiveBean.title.value;
        nextPhotoImage = '';
      } else {
        nextTaskTitle = S.of(_model.context).no_task;
        nextTaskDesc = S.of(_model.context).no_task_desc;
        nextPhotoImage = R.assetsImagesIcPassAll;
      }

      await PageConfig.instance.startDetectiveChangeTaskPage(
        _model.context,
        currentTaskTitle: _model.buildTaskTitle.value,
        currentTaskDesc: _model.buildTaskDesc.value,
        currentPeopleSvgPath: _model.peopleSvgPath,
        currentPhotoImage: _model.photoImage,
        nextTaskTitle: nextTaskTitle,
        nextTaskDesc: nextTaskDesc,
        nextPhotoImage: nextPhotoImage,
      );

      //未批准
      _model.isApproved = false;
      _model.showGo = true;

      //通关
      if (customsPass > gameDetectiveList.length - 1) {
        _completeAll();
        return;
      }

      //显示下一个案件的信息
      _gameDetectiveBean = gameDetectiveList[customsPass];
      _model.buildTaskTitle = BuildText(() => S.current.task);
      _model.buildTaskDesc = _gameDetectiveBean.title;
      _model.photoImage = null;
      _model.peopleSvgPath = null;
    }

    //切换语言需要刷新一次
    _model.refresh();
  }

  void startDetective() {
    if (_customsPass == null || !_model.showGo) return;
    FeedbackUtil.click();
    if (_customsPass > gameDetectiveList.length - 1) {
      showPassAllDialog(_model.context);
      return;
    }

    umengEvent(name: "home_play_detective");

    PageConfig.instance.startDetectivePage(_model.context, level: _customsPass);
  }

  void onPen() {
    umengEvent(name: "home_detective_click_pen_list");
    FeedbackUtil.click();

    PageConfig.instance.startBrushListPage(_model.context);
  }

  void onSignIn() {
    umengEvent(name: "home_detective_click_sign_in");
    FeedbackUtil.click();

    PageConfig.instance.startSignInPage(_model.context);
  }

  void onStore() {
    umengEvent(name: "home_detective_click_store_page");
    FeedbackUtil.click();

    _model.globalModel.isGameToStore = false;
    PageConfig.instance.startStorePage(_model.context);
  }

  void onBack(){
    FeedbackUtil.click();

    Navigator.pop(_model.context);
  }
}
