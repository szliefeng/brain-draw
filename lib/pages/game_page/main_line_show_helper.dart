import 'dart:async';

import 'package:bestBrain/dialog/reward_light_dialog/reward_light_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/model/provider/game_model/game_help_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_like_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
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
import 'package:bestBrain/utils/supercharged_compat.dart';

class MainLineShowHelper {
  static void startMainLineShow(GameModel model, Timer? timer) async {
    final level = model.baseGame.level;
    final context = model.context;
    final remoteConfigModel = model.baseGame.remoteConfigModel;

    if (!model.isEraseMode) {
      showPlayTutorial(model.context, level, timer);
      showTipTutorial(model, timer);
      Future.delayed(400.milliseconds, () {
        //配置特定关卡弹出的奖励label
        if (model.baseGame.hintCount == hintCountConfig) {
          remoteConfigModel.configLevel(context, level + 1);
        }
        showAnswerAreaTip(context, model);
      });
      showNeedGuess(context, model);
    }

    level1TrackEvent(level);
    level5TrackEvent(level);
    if(level > minRewardedLevel){
      MainLineShowHelper.showRewardLevel(context, level, remoteConfigModel.rewardLevelList);
    }
    // MainLineShowHelper.showDefaultReward(context, model);
    Future.delayed(1.seconds, () {
      if (!model.isPetLeaving) {
        model.baseGame.checkPetDecorationNextUpgrade();
      }
    });
  }

  static Future showNotification(PetModel petModel, LockModeModel lockModeModel, GameModel model) async {
    //过关时，刷新宠物等级
    if (await petModel.logic.updateLevel(model.customsPass + 1, petLeaving: model.isPetLeaving)) return;

    if (await lockModeModel.logic.passLevel(model.customsPass + 1,
        onNext: () => model.baseGame.gameLevelTitleModel.resetHideLevelTitle(isRefresh: true))) return;

    //显示超过多少的标签
    if (await model.baseGame.gameHelpModel.showMoreThanLabel(model.customsPass)) return;
  }

  /// 第二关的提示教程
  static void showTipTutorial(GameModel model, Timer? timer) async {
    final gameHelpModel = model.baseGame.gameHelpModel;
    final paintModel = model.normalDrawImpl()!.paintBoardModel!;
    var spUtil = await SpUtil.instance;
    if (model.customsPass == drawTutorialAddLevel + 1 && !(spUtil.getBool(SharedPreferencesKeys.isShowTipTutorial) ?? false)) {
      gameHelpModel.isShowTutorial = true;
      paintModel.lock = true;

      timer = Timer(Duration(milliseconds: 1000), () {
        _showTutorial(model.context, () {
          model.normalDrawImpl()!.hintSuccess!();
        }, () {
          gameHelpModel.isShowTutorial = false;
          paintModel.lock = false;
        });
      });
    } else {
      gameHelpModel.isShowTutorial = false;
      paintModel.lock = false;
    }
  }

  ///在第二关时显示教程弹窗
  static void _showTutorial(BuildContext context, VoidCallback clickTargetCall, VoidCallback finishCall) {
    TutorialCoachMark(context, opacityShadow: 0.76, paddingFocus: 20, targets: [
      TargetFocus(
        keyTarget: GameHelpModel.hintKey,
        contents: [
          ContentTarget(child: GameTutorialStep1()),
        ],
      ),
      TargetFocus(
        keyTarget: GameHelpModel.hintKey,
        contents: [
          ContentTarget(child: GameTutorialStep2()),
          ContentTarget(child: GameTutorialStep2Light()),
        ],
      ),
      TargetFocus(
        keyTarget: GameHelpModel.hintKey,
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
      ..show(overlayState: GameHelpModel.overlayKey.currentState);
  }

  /// 画画的教程
  static Future showPlayTutorial(BuildContext context, int customsPass, Timer? timer) async {
    var spUtil = await SpUtil.instance;
    if (spUtil.getBool(SharedPreferencesKeys.showDrawTutorial) ?? true) {
      if (customsPass == drawTutorialAddLevel) {
        timer = Timer(Duration(milliseconds: 1000), () async {
          umengEvent(name: "show_tutorial_dialog");
          await showTutorialDialog(context);
        });
      }
    }
  }

  static void showDefaultReward(BuildContext context, GameModel model) async {
    var num = model.baseGame.remoteConfigModel.defaultsRewardedNum;
    if (model.customsPass == defaultRewardedLevel && num != 0 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showDefaultReward)) {
      showRewardLightDialog(context, count: num, isHideBag: true, onNext: () {
        model.baseGame.gameLevelTitleModel.resetHideLevelTitle();
      });
      BuriedPointUtils.instance.gtGetItem("默认的道具奖励", num, Provider.of<PlayerModel>(context, listen: false).light);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showDefaultReward);
    }
  }

  static void showNeedGuess(BuildContext context, GameModel model) async {
    if (model.customsPass == 5 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showNeedGuessDialog)) {
      model.baseGame.gameHelpModel.showNeedGuess();
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showNeedGuessDialog);
    }
  }

  ///有奖励的关卡
  static void showRewardLevel(BuildContext context, int customsPass, List<String> levelList) async {
    if (levelList.contains("${customsPass + 1}") && !await AdjustHelper.onlyOnceSp("reward_level_${customsPass + 1}")) {
      final num = Provider.of<RemoteConfigModel>(context, listen: false).levelRewardedNum;
      showRewardLightDialog(context, count: num, isHideBag: true);
      BuriedPointUtils.instance.gtGetItem("有奖励的关卡奖励", num, Provider.of<PlayerModel>(context, listen: false).light);
      AdjustHelper.setOnlyOnceSp("reward_level_${customsPass + 1}");
    }
  }

  static void showRating(int customPass) {
    if (customPass == 9) {
      debugPrint("show Rating");
      InAppReviewHelp.requestReview();
    }
  }

  ///第10关显示
  static void showAnswerAreaTip(BuildContext context, GameModel model) async {
    if (model.customsPass == drawTutorialAddLevel + 9 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog)) {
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

  static Future showLikeTip(int customPass, GameLikeModel model) async {
    var spUtil = await SpUtil.instance;
    var count = spUtil.getInt(SharedPreferencesKeys.showLikeTip) ?? 0;
    if (true && (customPass == 7 || customPass == 8)) {
      count++;
      spUtil.putInt(SharedPreferencesKeys.showLikeTip, count);
      model.showGoodTip();
      umengEvent(name: 'show_like_tip');
    }
  }

  static void showPetLeavingTip(int custom, GameModel model) async {
    debugPrint('xsw level: $custom}');
    if (custom > 6 && (custom - 6) % 10 == 0) {
      var sp = await SpUtil.instance;
      var sceneLevel = sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
      var scene = Provider.of<PetModel>(model.context, listen: false).logic.level2SceneLevel(custom);

      debugPrint('xsw sceneLevel: $sceneLevel scene: $scene');
      if (sceneLevel < scene && !model.isPetLeaving) {
        model.baseGame.gameLevelTitleModel.showUpgradeSceneTips(onEnd: () {
          model.petLeaving();
        });
      }
    }
  }
}
