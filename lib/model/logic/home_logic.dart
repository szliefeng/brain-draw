import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/light_convert_coin_dialog.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/event/event_bus.dart';
import 'package:bestBrain/model/event/home_event.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';

class HomeLogic {
  HomeModel _model;

  StreamSubscription _streamSubscription;

  HomeLogic(this._model);

  void initEventBus() {
    eventBus.on<HomeEvent>().listen((event) {
      switch (event.id) {
        case EVENT_HOME_PET_EDIT:
          _model.page = PAGE_PET;
          _enterPet();
          _model.refresh();
          break;
        case EVENT_HOME_PET_EDIT_EGG_ROTATE:
          _model.page = PAGE_PET;
          _enterPet();
          _model.eggController?.forward(from: 0);
          _model.refresh();
          break;
        case EVENT_HOME_PET_EDIT_EGG_BROKEN:
          _model.page = PAGE_PET;
          _enterPet();
          _model.isShowPetContinue = true;
          _model.refresh();
          break;
        case EVENT_HOME_MAIN_LINE:
          _model.page = PAGE_MAIN_LINE;
          _model.homeMainLineListModel.logic.updatePage(0);
          _exitPet();
          _model.refresh();
          break;
        case EVENT_HOME_MAIN_LINE_STORY:
          _model.page = PAGE_MAIN_LINE;
          _model.homeMainLineListModel.logic.updatePage(1);
          _exitPet();
          _model.refresh();
          break;
        case EVENT_HOME_BALL:
          _model.page = PAGE_BALL;
          _exitPet();
          _model.refresh();
          break;
        case EVENT_HOME_DETECTIVE:
          _model.page = PAGE_DETECTIVE;
          _exitPet();
          _model.refresh();
          break;
      }
    });
  }

  void init() {
    _model.playerModel.logic.checkOldLight(_model.context);
  }

  void onSettings() async {
    umengEvent(name: "click_setting");
    FeedbackUtil.click();

    await showInterstitial(_model.context);
    showSettingDialog(_model.context);
  }

  void onPen() {
    umengEvent(name: "click_pen_list");
    FeedbackUtil.click();

    PageConfig.instance.startBrushListPage(_model.context);
  }

  void onSignIn() {
    umengEvent(name: "home_click_sign_in");
    FeedbackUtil.click();

    PageConfig.instance.startSignInPage(_model.context);
  }

  void onStore() {
    umengEvent(name: "home_click_store_page");
    FeedbackUtil.click();

    _model.globalModel.isGameToStore = false;
    PageConfig.instance.startStorePage(_model.context);
  }

  void onEnterPet() {
    if (_model.isPetEditPage) return;

    _enterPet();
    _model.refresh();
  }

  void _enterPet() {
    _model.isPetEditPage = true;
    _model.petEditController?.forward();
  }

  void onExitPet() {
    _exitPet();
    _model.refresh();
  }

  void _exitPet() {
    _model.isPetEditPage = false;
    _model.isShowPetContinue = false;
    _model.petEditController?.reverse();
  }

  void onContinue() {
    FeedbackUtil.click();

    PageConfig.instance.startNormalGamePage(_model.context);

    _model.isShowPetContinue = false;
  }

  void onChangePage(int page) {
    if (_model.page == page) return;

    _model.page = page;
    _model.refresh();
  }

  Future<bool> onWillPop() async {
    if (_model.isPetEditPage) {
      onExitPet();
      return false;
    }

    return true;
  }

  void dispose() {
    _streamSubscription?.cancel();
    _streamSubscription = null;
  }
}
