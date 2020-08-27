import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:bestBrain/dialog/answer_area_tip_dialog/answer_area_tip_dialog.dart';
import 'package:bestBrain/dialog/rating_dialog.dart';
import 'package:bestBrain/dialog/reward_light_dialog/reward_light_dialog.dart';
import 'package:bestBrain/dialog/select_mode_statistical_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step1.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2.dart';
import 'package:bestBrain/pages/game_page/game_tutorial_step2_light.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/utils/tflite_utils.dart';
import 'package:bestBrain/widgets/reward_light_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';

class GameHelper {
  ///原素材的宽
  static final double materialWidth = 360;

  ///原素材的高
  static final double materialHeight = 430;

  ///教程遮罩层Key
  static GlobalKey overlayKey = GlobalKey();

  //教程步骤Key
  static GlobalKey hintKey = GlobalKey();

  ///根据实际屏幕大小转换验证范围
  static RectScope conversionRect(RectScope rectScope, Size size) {
    double scaleX = size.width / materialWidth;
    double scaleY = size.height / materialHeight;
    return RectScope(
        rectScope.left * scaleX, rectScope.top * scaleY, rectScope.width * scaleX, rectScope.height * scaleY);
  }

  static RectScope globalKeyOffsetRect(GlobalKey gameEffectKey, GlobalKey paintKey, RectScope rectScope) {
    var offsetXY = getOffset(gameEffectKey, paintKey);
    debugPrint("offsetXy --> ${offsetXY}");
    return RectScope(rectScope.left + offsetXY.dx, rectScope.top + offsetXY.dy, rectScope.width, rectScope.height);
  }

  static Offset getOffset(GlobalKey gameEffectKey, GlobalKey paintKey) {
    RenderBox gameRender = gameEffectKey.currentContext.findRenderObject();
    var gameOffset = gameRender.localToGlobal(Offset.zero);
    RenderBox paintRender = paintKey.currentContext.findRenderObject();
    var paintOffset = paintRender.localToGlobal(Offset.zero);
    var offsetXY = gameOffset - paintOffset;
    return offsetXY;
  }

  ///校验范围，以用户画出的范围中心点和初始的范围区域进行判断，避免用户画到范围之外。
  static bool checkRange(RectScope scope, Offset offset) {
    debugPrint("check Range scope --> ${scope.toString()}");
    if (offset.dx < scope.left + scope.width &&
        offset.dx > scope.left &&
        offset.dy < scope.top + scope.height &&
        offset.dy > scope.top) {
      return true;
    }
    return false;
  }

  ///保存当前关卡数据
  static void saveCustomsPass({int pass}) async {
    var sp = await SpUtil.instance;
    var customsPass;
    var defaultPasss = sp.get(SharedPreferencesKeys.customsPass) ?? 0;

    if (pass != null) {
      customsPass = pass + 1;
      if (pass == defaultPasss) {
        sp.putInt(SharedPreferencesKeys.customsPass, customsPass);
        GameHelper.restoreLightBulbCount();
      }
    } else {
      customsPass = defaultPasss + 1;
      sp.putInt(SharedPreferencesKeys.customsPass, customsPass);
      GameHelper.restoreLightBulbCount();
    }

    //关卡打点
    AdjustHelper.levelTrackEvent(customsPass);
    if (customsPass >= gameProfileList.length && !await AdjustHelper.onlyOnceSp(AdjustHelper.pass_level_last)) {
      ///完成整个关卡
      debugPrint("打点完成整个关卡");

      ///表示已通关。
      umengEvent(name: "have_customs_clearance");
      AdjustHelper.adjustTrackEvent(AdjustHelper.pass_level_last);
      AdjustHelper.setOnlyOnceSp(AdjustHelper.pass_level_last);
    }
  }

  ///在第一关的时候去显示引导弹窗
  static void firstShowTutorialDialog(BuildContext context, int customsPass, Timer timer) async {
    var spUtil = await SpUtil.instance;
    if (!(spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? false)) {
      if (customsPass == 0) {
        timer = Timer(Duration(milliseconds: 1000), () {
          umengEvent(name: "show_tutorial_dialog");
          showTutorialDialog(context);
        });
      }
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

  static void showDefaultRewardDialog(BuildContext context, int customsPass) async {
    if (customsPass == 2 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showDefaultReward)) {
      showRewardLightDialog(context, count: Provider.of<RemoteConfigModel>(context, listen: false).defaultsRewardedNum);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showDefaultReward);
    }
  }

  static void autoShowAnswerAreaTipDialog(BuildContext context, int customsPass) async {
    if (customsPass == 8 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog)) {
      showAnswerAreaTipDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showAnswerAreaTipDialog);
    }
  }

  static void showAddLight(BuildContext context, VoidCallback onNext, {int count = 2}) {
    OverlayEntry addLightOverlayEntry;

    addLightOverlayEntry = OverlayEntry(
      builder: (_) => Center(
        child: RewardLightAnimGroup(
          count: count,
          onUpdate: () {
            Provider.of<GlobalModel>(context, listen: false).tipChangeStr = "";
            Provider.of<GlobalModel>(context, listen: false).logic.increaseTipCount(1, isUpdate: false);
          },
          onComplete: () {
            debugPrint("onComplete");
            addLightOverlayEntry?.remove();
            onNext();
          },
        ),
      ),
    );

    Overlay.of(context).insert(addLightOverlayEntry);
  }

  static String lightAnimationName(int hintCount) {
    var animationName;
    if (hintCount == 3) {
      animationName =  "static";
    } else if (hintCount == 2) {
      animationName =  "light bulb";
    } else if (hintCount == 1) {
      animationName =  "Switch";
    }
    debugPrint("animationName --> $animationName");
    return animationName;
  }

  static Future<Tuple2<List, List>> specialLevel(Tuple2<List, List> recognitions, GameProfileBean gameProfileBean,
      int paintIndex, ui.Image image, TfliteUtils tfliteUtils) async {
    ui.Image rotatedImage;
    Tuple2<List, List> recognitionList;

    if (recognitions != null) {
      List result = recognitions.item1.map((result) => result['label']).toList().cast();

      //针对特殊关卡做180度旋转处理。
      if ((gameProfileBean.answer[0] == "carrot" || gameProfileBean.answer[0] == "light bulb") &&
          !isContainsAnswer(result, gameProfileBean)) {
        rotatedImage = await ImageUtils.rotatedImage(image: image, angle: pi);
        recognitionList = await tfliteUtils?.detectImage(
            rotatedImage, paintIndex, gameProfileBean.tfResultCount, gameProfileBean.tfThreshold);
        rotatedImage.dispose();
      } else if ((gameProfileBean.answer[0] == "bone" ||
              gameProfileBean.answer[0] == "razor" ||
              gameProfileBean.answer[0] == "hammer" ||
              gameProfileBean.answer[0] == "eraser" ||
              gameProfileBean.answer[0] == "sleeping bag" ||
              gameProfileBean.answer[0] == "cursor" ||
              gameProfileBean.answer[0] == "banknote" ||
              gameProfileBean.answer[0] == "hook") &&
          !isContainsAnswer(result, gameProfileBean)) {
        //针对特殊关卡作45度旋转处理
        for (var i = 1; i < 5; i++) {
          rotatedImage = await ImageUtils.rotatedImage(image: image, angle: i * pi / 4);
          recognitionList = await tfliteUtils?.detectImage(
              rotatedImage, paintIndex, gameProfileBean.tfResultCount, gameProfileBean.tfThreshold);
          result = recognitionList.item1.map((result) => result['label']).toList().cast();
          if (isContainsAnswer(result, gameProfileBean)) {
            break;
          }
        }
        rotatedImage.dispose();
      } else {
        recognitionList = recognitions;
      }
    }

    return recognitionList;
  }

  static bool isContainsAnswer(List result, GameProfileBean gameProfileBean) {
    bool isContains;

    for (String answer in gameProfileBean.answer) {
      if (result.contains(answer)) {
        isContains = true;
        break;
      } else {
        isContains = false;
      }
    }

    return isContains;
  }

  ///是否是故事关卡
  static GameStoryBean isStoryLevel(dynamic bean) {
    if (bean is GameStoryBean) {
      return bean;
    } else {
      return null;
    }
  }

  static GameProfileBean getGameProfileBean(dynamic bean) {
    if (bean is GameProfileBean) {
      return bean;
    } else if (bean is GameStoryBean) {
      return bean.profileList[0];
    }
  }

  static String getGameProfileTitle(dynamic bean) {
    if (bean is GameStoryBean) {
      return "故事模式";
    } else if (bean is GameProfileBean) {
      return bean.answer.toString();
    }
  }

  static Future level10showRatingDialog(int customPass, BuildContext context) async {
    if (customPass == 9 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showRatingDialog)) {
      await showRatingDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showRatingDialog);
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

  static String getErrorHitText(List result, List allResult, GameModel model, BuildContext context) {
    //最接近区间的起点
    int i = result.length;

    double minIndex;

    String errorText;
    debugPrint("pre allResult --> ${allResult.length} result --> $allResult");

    ///先判断所有选项是否包含答案
//    var filterList = allResult.where((value) => value['confidence'] > 0.001).toList();

    var filterResult = allResult.map((result) => result['label']).toList().cast();

    debugPrint("next allResult --> ${filterResult.length} result --> $allResult");

    //最接近区间的终点
    int j = i + (filterResult.length ~/ 6);

    var isAllContain = isContainsAnswer(filterResult, model.gameProfile);

    debugPrint("isAllContain --> $isAllContain");

    if (isAllContain) {
      ///找到答案里最接近的位置
      var index = findResultMinIndex(filterResult, model.gameProfile.answer);
      var minResult = allResult.firstWhere((element) => element['label'] == filterResult[index]);
      minIndex = minResult['confidence'];

      var isContain = index >= i && index < j;

      debugPrint("isContain --> $isContain");

      if (isContain && minIndex > 0.03) {
        errorText = S.of(context).PoorLittle;
      } else {
        if (model.minErrorIndex == null) {
          errorText = S.of(context).almostRight;
        } else if (minIndex < 0.001) {
          errorText = S.of(context).furtherAwayFromTheAnswer;
        } else {
          if (minIndex < model.minErrorIndex) {
            errorText = S.of(context).furtherAwayFromTheAnswer;
          } else {
            errorText = S.of(context).almostRight;
          }
        }
        debugPrint("index --> $index minIndex --> ${minIndex}  model index --> ${model.minErrorIndex}");
      }
      model.minErrorIndex = minIndex;
    } else {
      errorText = S.of(context).HowIsThatPossible;
    }
    return errorText;
  }

  static String getErrorHitText2(List result, List allResult, GameModel model, BuildContext context) {
    //最接近区间的起点
    int i = result.length;
    //最接近区间的终点
    int j = i + 15;
    int minIndex;

    String errorText;

    var filterResult = allResult.map((result) => result['label']).toList().cast();

    ///先判断所有选项是否包含答案
    var isAllContain = isContainsAnswer(filterResult, model.gameProfile);
    if (isAllContain) {
      ///找到答案里最接近的位置
      minIndex = findResultMinIndex(filterResult, model.gameProfile.answer);

      var isContain = isContainsAnswer(filterResult.sublist(i, j), model.gameProfile);
      if (isContain) {
        errorText = S.of(context).PoorLittle;
      } else {
        if (model.minErrorIndex == null) {
          errorText = S.of(context).almostRight;
        } else {
          if (minIndex > model.minErrorIndex) {
            errorText = S.of(context).furtherAwayFromTheAnswer;
          } else {
            errorText = S.of(context).almostRight;
          }
        }
        model.minErrorIndex = minIndex;
      }
    } else {
      errorText = S.of(context).HowIsThatPossible;
    }
    return errorText;
  }

  static String getErrorHitText3(List result, List allResult, GameModel model, BuildContext context) {
    //最接近区间的起点
    int i = result.length;

    double minIndex;

    String errorText;
    debugPrint("pre allResult --> ${allResult.length} result --> $allResult");

    var filterResult = allResult.map((result) => result['label']).toList().cast();

    debugPrint("next allResult --> ${filterResult.length} result --> $allResult");

    //最接近区间的终点
    int j = i + (filterResult.length ~/ 3);

    var isAllContain = isContainsAnswer(filterResult, model.gameProfile);

    debugPrint("isAllContain --> $isAllContain");

    if (isAllContain) {
      ///找到答案里最接近的位置
      var index = findResultMinIndex(filterResult, model.gameProfile.answer);
      var minResult = allResult.firstWhere((element) => element['label'] == filterResult[index]);
      minIndex = minResult['confidence'];

      var isContain = index >= i && index < j;

      debugPrint("isContain --> $isContain");
      if (isContain) {
        errorText = S.of(context).PoorLittle;
      } else {
        errorText = S.of(context).HowIsThatPossible;
      }
      debugPrint("index --> $index minIndex --> ${minIndex}  model index --> ${model.minErrorIndex}");
      model.minErrorIndex = minIndex;
    } else {
      errorText = S.of(context).HowIsThatPossible;
    }
    return errorText;
  }

  static int findResultMinIndex(List result, List answer) {
    int minIndex;
    for (int i = 0; i < result.length; i++) {
      if (answer.contains(result[i])) {
        minIndex = i;
      }
    }
    return minIndex;
  }

  static void restoreLightBulbCount() {
    debugPrint("restoreLightBulbCount");
    saveLightBulbCount(hintCountConfig);
  }

  static void saveLightBulbCount(int count) async {
    var spUtil = await SpUtil.instance;
    spUtil.putInt(SharedPreferencesKeys.lightBulbCount, count);
  }

  static Future<int> getLightBulbCount()async{
    var spUtil = await SpUtil.instance;
    var count = await spUtil.getInt(SharedPreferencesKeys.lightBulbCount);
    return count ?? hintCountConfig;
  }

}
