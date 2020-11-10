import 'package:bestBrain/model/provider/home_main_line_list_model.dart';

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
