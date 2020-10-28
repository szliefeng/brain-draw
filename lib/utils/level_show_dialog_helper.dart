import 'dart:async';

import 'package:bestBrain/dialog/answer_area_tip_dialog/answer_area_tip_dialog.dart';
import 'package:bestBrain/dialog/rating_dialog.dart';
import 'package:bestBrain/dialog/reward_light_dialog/reward_light_dialog.dart';
import 'package:bestBrain/dialog/select_mode_statistical_dialog.dart';
import 'package:bestBrain/dialog/show_tutorial_story_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step1.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2_light.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class LevelShowDialogHelper {
  ///教程遮罩层Key
  static GlobalKey overlayKey = GlobalKey();

  //教程步骤Key
  static GlobalKey hintKey = GlobalKey();

  static void showTipTutorial(GameModel model, Timer timer) async {
    var spUtil = await SpUtil.instance;
    if (model.customsPass == 1 && !(spUtil.getBool(SharedPreferencesKeys.isShowTipTutorial) ?? false)) {
      model.changeTutorial(true);

      timer = Timer(Duration(milliseconds: 1000), () {
        showTutorial(model.context, () {
          model.hintSuccess();
        }, () {
          model.changeTutorial(false);
        });
      });
    } else {
      model.changeTutorial(false);
    }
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
  static Future firstShowTutorialDialog(BuildContext context, int customsPass, Timer timer, VoidCallback onNext) async {
    var spUtil = await SpUtil.instance;
    if (spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? true) {
      if (customsPass == 0) {
        timer = Timer(Duration(milliseconds: 1000), () async {
          umengEvent(name: "show_tutorial_dialog");
          await showTutorialDialog(context);
          timer = Timer(Duration(milliseconds: 500), () {
            onNext();
          });
        });
      }
    } else {
      onNext();
    }
  }

  ///第三关显示
  static void showDefaultRewardDialog(GameModel model, int customsPass) async {
    if (customsPass == 2 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showDefaultReward)) {
      showRewardLightDialog(model.context,
          count: Provider.of<RemoteConfigModel>(model.context, listen: false).defaultsRewardedNum,isHideBag: true);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showDefaultReward);
    }
  }

  ///有奖励的关卡
  static void showRewardLevelListDialog(GameModel model, int customsPass, List<String> levelList) async {
    if (levelList.contains("${customsPass + 1}") && !await AdjustHelper.onlyOnceSp("reward_level_${customsPass + 1}")) {
      showRewardLightDialog(model.context,
          count: Provider.of<RemoteConfigModel>(model.context, listen: false).levelRewardedNum, isHideBag: true);
      AdjustHelper.setOnlyOnceSp("reward_level_${customsPass + 1}");
    }
  }

  ///第9关显示
  static void autoShowAnswerAreaTipDialog(BuildContext context, int customsPass) async {
    if (customsPass == 8 && Provider.of<RemoteConfigModel>(context,listen: false).areaLimit != 1 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog)) {
      showAnswerAreaTipDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog);
    }
  }

  static Future level10showRatingDialog(int customPass, BuildContext context) async {
    if (customPass == 9 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showRatingDialog)) {
      await showRatingDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showRatingDialog);
    }
  }

  static Future level5showTutorialDialog(bool openStory, BuildContext context) async {
    if (openStory && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showTutorialStoryDialog)) {
      umengEvent(name: "show_tutorial_story_dialog");
      await showTutorialStoryDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showTutorialStoryDialog);
    }
  }

  static Future level6showRatingDialog(int customPass, BuildContext context, bool openModeStatistics) async {
    if (customPass == 5 &&
        !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showSelectModeDialog) &&
        openModeStatistics) {
      await showSelectModeStatisticalDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showSelectModeDialog);
    }
  }

  static Future level1TrackEvent(int customPass) async {
    if (customPass == 0 && !await AdjustHelper.onlyOnceSp(AdjustHelper.open_level_1)) {
      AdjustHelper.adjustTrackEvent(AdjustHelper.open_level_1);
      AdjustHelper.setOnlyOnceSp(AdjustHelper.open_level_1);
    }
  }
}
