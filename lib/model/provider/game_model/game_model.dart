import 'package:bestBrain/dialog/share_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/base_game.dart';
import 'package:bestBrain/model/provider/game_model/erase_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:bestBrain/model/bean/game_profile_bean.dart';

class GameModel with ChangeNotifier {
  static final GlobalKey gameEffectKey = GlobalKey();

  ///提示次数。
  int get hintCount => baseGame.hintCount;

  GameProfileBean get gameProfile => baseDraw().gameProfile;

  EraseBean get eraseBean => eraseDraw().eraseBean;

  String get umentTag => baseGame.umentTag;

  BuildContext context;

  //是否是 没玩过的关卡
  bool get isNewLevel => baseGame.isNewLevel;

  ///是否继续玩 0表示是，1表示不是
  int get isContinue => baseGame.isContinue;

  int get customsPass => baseGame.level;

  int get gameMode => baseGame.gameMode;

  bool get isEraseMode => gameMode == eraseMode;

  BaseGame baseGame;

  BaseDrawGame baseDraw() {
    if (baseGame is BaseDrawGame) {
      return baseGame as BaseDrawGame;
    }
    return null;
  }

  BaseNormalDraw normalDraw() {
    if (baseGame is BaseNormalDraw) {
      return baseGame as BaseNormalDraw;
    }
    return null;
  }

  BaseEraseDraw eraseDraw() {
    if (baseGame is BaseEraseDraw) {
      return baseGame as BaseEraseDraw;
    }
    return null;
  }

  GameModel(this.context, {int selectLevel, int gameMode, int startGameMode}) {
    baseGame = BaseDrawGame.createFactory(gameMode);
    baseGame
      ..initContext(context)
      ..setGameModel(this)
      ..startGame(selectLevel)
      ..loadGameResources();
  }

  ///底部清除按钮
  void onBottomClear(BuildContext context, FlareControls controls) {
    FeedbackUtil.click();
    baseDraw().clear();
  }

  void onShare(BuildContext context) {
    FeedbackUtil.click();
    showShareDialog(context, gameProfileBean: gameProfile, umentTag: umentTag);
  }

  ///返回按钮
  void onTopBack() {
    umengEvent(name: "game_back");
    FeedbackUtil.click();
    baseGame.failLevelDotEvent();
  }

  ///使用提示
  void usingTips(BuildContext context) {
    baseGame.usingTips();
  }

  ///下一个关卡
  void nextLevel({bool ad = false}) async {
    if (ad) await showInterstitial(context, '下一个关卡');
    baseGame.nextLevel();
  }

  void onAnswerTip() {
    umengEvent(name: 'game_answer_tip', map: {'level': umentTag});
    baseGame.gameLevelTitleModel.showAreaTips();
  }

  void refresh() {
    notifyListeners();
  }
}
