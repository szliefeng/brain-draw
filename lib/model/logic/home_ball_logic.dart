import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';

class HomeBallLogic {
  HomeBallModel _model;

  HomeBallLogic(this._model);

  Future getLevel() async {
    var sp = await SpUtil.instance;
    _model.level = sp.getInt(SharedPreferencesKeys.ballCustomsPass) ?? 0;
  }

  void updatePage() async {
    await getLevel();
    jumpPage();

    _model.refresh();
  }

  void jumpPage() {
    var page = _model.level ~/ 9;
    _model.pageController?.animateToPage(page, duration: Duration(milliseconds: 10), curve: Curves.ease);
  }

  void onItem(int index) {
    if (index <= _model.level) {
      umengEvent(name: "home_click_balls_item", label: "${gameBallList[index].levelId}");
      FeedbackUtil.click();
      PageConfig.instance.startGamePage(_model.context, selectLevel: index, gameMode: ballsMode);
    }
  }

  void onPlay() {
    umengEvent(name: "home_play_balls");
    FeedbackUtil.click();

    if (_model.level >= gameBallList.length) {
      PageConfig.instance.startGameCompletePage(_model.context, gameModel: ballsMode);
    } else {
      PageConfig.instance.startGamePage(_model.context, selectLevel: _model.level, gameMode: ballsMode);
    }
  }

  void onPen() {
    umengEvent(name: "home_ball_click_pen_list");
    FeedbackUtil.click();

    PageConfig.instance.startBrushListPage(_model.context);
  }

  void onSignIn() {
    umengEvent(name: "home_ball_click_sign_in");
    FeedbackUtil.click();

    PageConfig.instance.startSignInPage(_model.context);
  }

  void onStore() {
    umengEvent(name: "home_ball_click_store_page");
    FeedbackUtil.click();

    _model.globalModel.isGameToStore = false;
    PageConfig.instance.startStorePage(_model.context);
  }

  void onBack(){
    FeedbackUtil.click();

    Navigator.pop(_model.context);
  }
}
