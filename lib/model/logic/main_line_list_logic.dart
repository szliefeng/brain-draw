import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';

class HomeMainLineListLogic {
  HomeMainLineListModel _model;

  HomeMainLineListLogic(this._model);

  void setShrinkageTopBar(bool b) {
    _model.isShrinkageTopBar = b;
    _model.refresh();
  }

  void updatePage(int page) {
    _model.pageController?.jumpToPage(page);
  }
}
