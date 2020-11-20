import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/event/event_bus.dart';
import 'package:bestBrain/model/event/home_event.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_tutorial_step1.dart';
import 'package:bestBrain/pages/home_page/child/home_tutorial_step2.dart';
import 'package:bestBrain/pages/home_page/child/home_tutorial_step3.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:tutorial_coach_mark/animated_focus_light.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class HomeLogic {
  HomeModel _model;

  StreamSubscription _streamSubscription;

  Timer _tabTipTimer;

  HomeLogic(this._model);

  void initEventBus() {
    eventBus.on<HomeEvent>().listen((event) {
      switch (event.id) {
        case EVENT_HOME_PET_EDIT:
          _model.page = PAGE_PET;
          _enterPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_PET_EDIT_EGG_ROTATE:
          _model.page = PAGE_PET;
          _enterPetEdit();
          _model.eggController?.forward(from: 0);
          _model.refresh();
          break;
        case EVENT_HOME_PET_EDIT_EGG_BROKEN:
          _model.page = PAGE_PET;
          _enterPetEdit();
          _model.isShowPetContinue = true;
          _model.refresh();
          break;
        case EVENT_HOME_MAIN_LINE:
          _model.page = PAGE_MAIN_LINE;
          _model.homeMainLineListModel.logic.updatePage(0);
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_MAIN_LINE_STORY:
          _model.page = PAGE_MAIN_LINE;
          _model.homeMainLineListModel.logic.updatePage(1);
          if (event.data != null) _model.storyListModel.scrollToIndex(event.data);
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_BALL:
          _model.page = PAGE_BALL;
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_DETECTIVE:
          _model.page = PAGE_DETECTIVE;
          _exitPetEdit();
          _model.refresh();
          break;
      }
    });
  }

  Future autoTask() async {
    //如果显示了教程 就不进行后面的弹框操作了
    if (await showHomeTutorial()) return;

    if (await checkSignInToday()) await PageConfig.instance.startSignInPage(_model.context);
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

  void onEnterPetEdit() {
    if (_model.isPetEditPage) return;

    _model.tabDetectiveTipController?.reverse();
    _model.tabBallTipController?.reverse();
    _model.homePetModel.logic.reverseUpgradeTip();

    _enterPetEdit();
    _model.refresh();
  }

  void _enterPetEdit() {
    _model.isPetEditPage = true;
    _model.petEditController?.forward();
  }

  void onExitPetEdit() {
    _exitPetEdit();
    _model.refresh();
  }

  void _exitPetEdit() {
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

    switch (page) {
      case PAGE_PET:
        playWave();
        break;
    }
    _model.homePetModel.logic.upgradeFinish();

    _model.page = page;
    _model.refresh();
  }

  Future<bool> onWillPop() async {
    if (_model.isPetEditPage) {
      onExitPetEdit();
      return false;
    }

    return true;
  }

  Future<bool> showHomeTutorial({bool test = false}) async {
    var completer = Completer<bool>();

    var sp = await SpUtil.instance;
    if (!test) {
      var homeTutorial = sp.getBool(SharedPreferencesKeys.homeTutorial) ?? false;
      if (homeTutorial) return false;

      umengEvent(name: 'show_home_tutorial');
    }

    TutorialCoachMark(_model.context, opacityShadow: 0.76, paddingFocus: 0, targets: [
      TargetFocus(
        keyTarget: _model.petTabKey,
        fullScreenTap: true,
        contents: [
          ContentTarget(child: HomeTutorialStep1()),
        ],
      ),
      TargetFocus(
        keyTarget: _model.groupTabKey,
        shape: ShapeLightFocus.RRect,
        fullScreenTap: true,
        contents: [
          ContentTarget(child: HomeTutorialStep2()),
        ],
      ),
      TargetFocus(
        keyTarget: _model.currentItemKey,
        identify: 3,
        contents: [
          ContentTarget(child: HomeTutorialStep3()),
        ],
      ),
    ], clickTarget: (target) {
      if (target.identify == 3) PageConfig.instance.startNormalGamePage(_model.context);
    }, finish: () async {
      umengEvent(name: 'home_tutorial_complete');
      sp.putBool(SharedPreferencesKeys.homeTutorial, true);

      completer.complete(true);
    })
      ..show();

    return completer.future;
  }

  void onLockDetective() {
    if (!_model.showTabDetectiveTip) {
      _model.showTabDetectiveTip = true;
      _model.refresh();
    }

    _model.tabDetectiveTipController?.forward();
    _model.tabBallTipController?.reverse();

    _delayCancelTip();
  }

  void onLockBall() {
    if (!_model.showTabBalTip) {
      _model.showTabBalTip = true;
      _model.refresh();
    }

    _model.tabBallTipController?.forward();
    _model.tabDetectiveTipController?.reverse();

    _delayCancelTip();
  }

  void hideTabDetectiveTip() {
    _model.showTabDetectiveTip = false;
    _model.refresh();
  }

  void hideTabBallTip() {
    _model.showTabBalTip = false;
    _model.refresh();
  }

  void _delayCancelTip() {
    _tabTipTimer?.cancel();
    _tabTipTimer = Timer(const Duration(seconds: 3), () {
      _model.tabDetectiveTipController?.reverse();
      _model.tabBallTipController?.reverse();
    });
  }

  void playWave(){
    _model.petDuckAnimController?.playWave();
  }

  void dispose() {
    _streamSubscription?.cancel();
    _streamSubscription = null;
    _tabTipTimer?.cancel();
  }
}
