import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

class HomeLogic {
  HomeModel _model;

  HomeLogic(this._model);

  void onPlay() async {
    umengEvent(name: "click_play");
    FeedbackUtil.click();

    var sp = await SpUtil.instance;
    int customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    debugPrint("customsPass --> $customsPass");

    if (customsPass >= gameNormalList.length) {
      ///表示已通关
      PageConfig.instance.startGameCompletePage(_model.context);
    } else {
      PageConfig.instance.startGamePage(_model.context);
    }
  }

  void onList() {
    umengEvent(name: "home_click_main_line_list");
    FeedbackUtil.click();
    PageConfig.instance.startMainLineListPage(_model.context);
  }

  void onBall() {
    umengEvent(name: "home_click_ball");
    FeedbackUtil.click();
    PageConfig.instance.startHomeBallPage(_model.context);
  }

  void onDetective() {
    umengEvent(name: "home_click_detective");
    FeedbackUtil.click();
    PageConfig.instance.startHomeDetectivePage(_model.context);
  }

  void onSettings() async {
    umengEvent(name: "click_setting");
    FeedbackUtil.click();

    await _model.showInterstitialModel.showInterstitial(_model.context);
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

  void onLight() {
    showToast('onLight');
  }

  void onCoin() {
    showToast('onCoin');
  }

  void onEnterPet() {
    if(_model.isPetEditPage) return;

    _model.isPetEditPage = true;
    _model.petEditController.forward();
  }

  void onExitPet() {
    _model.isPetEditPage = false;
    _model.petEditController.reverse();
  }

  Future<bool> onWillPop() async {
    if (_model.isPetEditPage) {
      onExitPet();
      return false;
    }

    return true;
  }

  void _startBallsPlay(BuildContext context) async {
    FeedbackUtil.click();
    PageConfig.instance.startGamePage(context, selectLevel: 0, gameMode: ballsMode);
  }
}
