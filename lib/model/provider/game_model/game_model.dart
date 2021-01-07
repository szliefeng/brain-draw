import 'dart:async';
import 'package:bestBrain/dialog/share_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/base_normal_draw.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:bestBrain/model/bean/game_profile_bean.dart';

class GameModel with ChangeNotifier {
  ///提示次数。
  int get hintCount => baseDraw.hintCount;

  GameProfileBean get gameProfile => baseDraw.gameProfile;

  String get umentTag => baseDraw.umentTag;

  final GlobalKey gameEffectKey = GlobalKey();

  BuildContext context;

  //是否是 没玩过的关卡
  bool get isNewLevel => baseDraw.isNewLevel;

  ///是否继续玩 0表示是，1表示不是
  int get isContinue => baseDraw.isContinue;

  int get customsPass => baseDraw.level;

  int get gameMode => baseDraw.gameMode;

  BaseDrawGame baseDraw;

  BaseNormalDraw normalDraw() {
    if (baseDraw is BaseNormalDraw) {
      return baseDraw as BaseNormalDraw;
    }
    return null;
  }

  GameModel(this.context, {int selectLevel, int gameMode, int startGameMode}) {
    baseDraw = BaseDrawGame.createFactory(gameMode);
    baseDraw
      ..initContext(context)
      ..setGameModel(this)
      ..startGame(selectLevel)
      ..loadGameResources();
  }

  ///底部清除按钮
  void onBottomClear(BuildContext context, FlareControls controls) {
    FeedbackUtil.click();
    baseDraw.clear();
  }

  void onShare(BuildContext context) {
    FeedbackUtil.click();
    baseDraw.gameDrawTipModel.cancelNoOperationTimer();
    showShareDialog(context, gameProfileBean: gameProfile, umentTag: umentTag);
  }

  ///返回按钮
  void onTopBack() {
    umengEvent(name: "game_back");
    FeedbackUtil.click();
    baseDraw.failLevelDotEvent();
  }

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    return baseDraw.usingTips(context);
  }

  ///下一个关卡
  void nextLevel({bool ad = false}) async {
    if (ad) await showInterstitial(context, '下一个关卡');
    baseDraw.nextLevel();
  }

  void onAnswerTip() {
    umengEvent(name: 'game_answer_tip', map: {'level': umentTag});
    baseDraw.gameLevelTitleModel.showAreaTips();
  }

  void refresh() {
    notifyListeners();
  }
}
