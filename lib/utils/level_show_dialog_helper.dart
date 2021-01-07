import 'dart:async';

import 'package:bestBrain/dialog/reward_light_dialog/reward_light_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step1.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2_light.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/in_app_review_help.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class LevelShowDialogHelper {
  ///教程遮罩层Key
  static GlobalKey overlayKey = GlobalKey();

  //教程步骤Key
  static GlobalKey hintKey = GlobalKey();

  static void showTipTutorial(GameModel model, Timer timer) async {
    var draw;
    if (model.gameMode == normalMode) {
      draw = (model.baseGame) as NormalDrawImpl;
    }
    var spUtil = await SpUtil.instance;
    if (model.customsPass == 1 && !(spUtil.getBool(SharedPreferencesKeys.isShowTipTutorial) ?? false)) {
      draw.changeTutorial(true);

      timer = Timer(Duration(milliseconds: 1000), () {
        showTutorial(model.context, () {
          draw.hintSuccess();
        }, () {
          draw.changeTutorial(false);
        });
      });
    }
    //TODO
    // else {
    //   draw.changeTutorial(false);
    // }
  }

  ///在第二关时显示教程弹窗
  static void showTutorial(BuildContext context, VoidCallback clickTargetCall, VoidCallback finishCall) {
    TutorialCoachMark(context, opacityShadow: 0.76, paddingFocus: 20, targets: [
      TargetFocus(
        keyTarget: hintKey,
        contents: [
          ContentTarget(child: GameTutorialStep1()),
        ],
      ),
      TargetFocus(
        keyTarget: hintKey,
        contents: [
          ContentTarget(child: GameTutorialStep2()),
          ContentTarget(child: GameTutorialStep2Light()),
        ],
      ),
      TargetFocus(
        keyTarget: hintKey,
        identify: -1,
        contents: [
          ContentTarget(child: GameTutorialStep2Light()),
        ],
      ),
    ], clickTarget: (target) {
      clickTargetCall();
    }, finish: () async {
      umengEvent(name: "show_tip_tutorial");
      var spUtil = await SpUtil.instance;
      spUtil.putBool(SharedPreferencesKeys.isShowTipTutorial, true);

      finishCall();
    })
      ..show(overlayState: overlayKey.currentState);
  }

  ///在第一关的时候去显示引导弹窗
  static Future firstShowTutorialDialog(BuildContext context, int customsPass, Timer timer) async {
    var spUtil = await SpUtil.instance;
    if (spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? true) {
      if (customsPass == 0) {
        timer = Timer(Duration(milliseconds: 1000), () async {
          umengEvent(name: "show_tutorial_dialog");
          await showTutorialDialog(context);
        });
      }
    }
  }

  static void showDefaultRewardDialog(BuildContext context, GameModel model) async {
    var num = model.baseGame.remoteConfigModel.defaultsRewardedNum;
    if (model.customsPass == 5 && num != 0 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showDefaultReward)) {
      showRewardLightDialog(context, count: num, isHideBag: true, onNext: () {
        model.baseGame.gameDrawTipModel.showNeedGuess();
      });
      BuriedPointUtils.instance.gtGetItem("默认的道具奖励", num, Provider.of<PlayerModel>(context, listen: false).light);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showDefaultReward);
    }
  }

  ///有奖励的关卡
  static void showRewardLevelListDialog(BuildContext context, int customsPass, List<String> levelList) async {
    if (levelList.contains("${customsPass + 1}") && !await AdjustHelper.onlyOnceSp("reward_level_${customsPass + 1}")) {
      final num = Provider.of<RemoteConfigModel>(context, listen: false).levelRewardedNum;
      showRewardLightDialog(context, count: num, isHideBag: true);
      BuriedPointUtils.instance.gtGetItem("有奖励的关卡奖励", num, Provider.of<PlayerModel>(context, listen: false).light);
      AdjustHelper.setOnlyOnceSp("reward_level_${customsPass + 1}");
    }
  }

  static void level10showRatingDialog(int customPass) {
    if (customPass == 9) {
      debugPrint("show Rating");
      InAppReviewHelp.requestReview();
    }
  }

  ///第9关显示
  static void showAnswerAreaDialog(BuildContext context, GameModel model) async {
    if (model.customsPass == 8 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog)) {
      model.baseGame.gameLevelTitleModel.showAreaTips();
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog);
    }
  }

  static Future level1TrackEvent(int customPass) async {
    if (customPass == 0 && !await AdjustHelper.onlyOnceSp(AdjustHelper.open_level_1)) {
      AdjustHelper.adjustTrackEvent(AdjustHelper.open_level_1);
      analyticsEvent(name: 'tutorial_begin');
      AdjustHelper.setOnlyOnceSp(AdjustHelper.open_level_1);
    }
  }

  static Future level5TrackEvent(int customPass) async {
    if (customPass == 4 && !await AdjustHelper.onlyOnceSp('tutorial_complete')) {
      analyticsEvent(name: 'tutorial_complete');
      AdjustHelper.setOnlyOnceSp('tutorial_complete');
    }
  }
}
