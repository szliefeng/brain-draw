import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';

class HomeMainLineListLogic{
  HomeMainLineListModel _model;

  HomeMainLineListLogic(this._model);

  void setShrinkageTopBar(bool b){
    _model.isShrinkageTopBar = b;
    _model.refresh();
  }

  void onPen() {
    umengEvent(name: "main_line_list_click_pen_list");
    FeedbackUtil.click();

    PageConfig.instance.startBrushListPage(_model.context);
  }

  void onSignIn() {
    umengEvent(name: "main_line_list_click_sign_in");
    FeedbackUtil.click();

    PageConfig.instance.startSignInPage(_model.context);
  }

  void onStore() {
    umengEvent(name: "main_line_list_click_store_page");
    FeedbackUtil.click();

    _model.globalModel.isGameToStore = false;
    PageConfig.instance.startStorePage(_model.context);
  }

  void onBack(){
    FeedbackUtil.click();

    Navigator.pop(_model.context);
  }
}