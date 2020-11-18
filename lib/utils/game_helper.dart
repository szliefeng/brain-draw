import 'dart:async';
import 'dart:math';
import 'dart:ui' as ui;

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/utils/tflite_utils.dart';
import 'package:bestBrain/widgets/reward_light_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameHelper {
  ///原素材的宽
  static final double materialWidth = 360;

  ///原素材的高
  static final double materialHeight = 430;

  static final List<String> _specialLevels = ["bone","razor","hammer","eraser","sleeping bag","cursor","banknote","glove","hook",
  "broom"];

  ///根据实际屏幕大小转换验证范围
  static RectScope conversionRect(RectScope rectScope, Size size) {
    double scaleX = size.width / materialWidth;
    double scaleY = size.height / materialHeight;
    return RectScope(
        rectScope.left * scaleX, rectScope.top * scaleY, rectScope.width * scaleX, rectScope.height * scaleY);
  }

  static RectScope globalKeyOffsetRect(GlobalKey gameEffectKey, GlobalKey paintKey, RectScope rectScope) {
    var offsetXY = getOffset(gameEffectKey, paintKey);
    debugPrint("offsetXy --> $offsetXY");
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
  static void saveCustomsPass({String key, int pass}) async {
    var sp = await SpUtil.instance;
    var customsPass;
    var defaultPasss = sp.get(key) ?? 0;

    if (pass != null) {
      customsPass = pass + 1;
      if (pass == defaultPasss) {
        sp.putInt(key, customsPass);
        GameHelper.restoreLightBulbCount();
      }
    } else {
      customsPass = defaultPasss + 1;
      sp.putInt(key, customsPass);
      GameHelper.restoreLightBulbCount();
    }

    //关卡打点
    AdjustHelper.levelTrackEvent(customsPass);
    if (customsPass >= gameNormalList.length && !await AdjustHelper.onlyOnceSp(AdjustHelper.pass_level_last)) {
      ///完成整个关卡
      debugPrint("打点完成整个关卡");

      ///表示已通关。
      umengEvent(name: "have_customs_clearance", label: "normalMode");
      AdjustHelper.adjustTrackEvent(AdjustHelper.pass_level_last);
      AdjustHelper.setOnlyOnceSp(AdjustHelper.pass_level_last);
    }
  }

  static void saveBallCustomsPass({String key, int pass}) async {
    var sp = await SpUtil.instance;
    var customsPass;
    var defaultPasss = sp.get(key) ?? 0;

    if (pass != null) {
      customsPass = pass + 1;
      if (pass == defaultPasss) {
        sp.putInt(key, customsPass);
      }
    } else {
      customsPass = defaultPasss + 1;
      sp.putInt(key, customsPass);
    }

    if (!await AdjustHelper.onlyOnceSp("ball_level:$pass")) {
      umengEvent(name: "ball_pass_level", label: "$pass");
      AdjustHelper.setOnlyOnceSp("ball_level:$pass");
    }

    if (customsPass >= gameBallList.length && !await AdjustHelper.onlyOnceSp("ball_pass_all")) {
      umengEvent(name: "have_customs_clearance", label: "ballMode");
      AdjustHelper.setOnlyOnceSp("ball_pass_all");
    }
  }

  static void showAddLight(BuildContext context, VoidCallback onNext, {int count = 2}) {
    OverlayEntry addLightOverlayEntry;

    addLightOverlayEntry = OverlayEntry(
      builder: (_) => Center(
        child: RewardLightAnimGroup(
          count: count,
          onUpdate: () => Provider.of<PlayerModel>(context, listen: false).logic.addLight(1),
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

  static String lightAnimationName(int hintCount, int storyMode) {
    var animationName;
    if (hintCount == 3 || (hintCount == 2 && storyMode == ballsMode)) {
      animationName = "static";
    } else if (hintCount == 2) {
      animationName = "light bulb";
    } else if (hintCount == 1) {
      animationName = "Switch";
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
          !isContainsAnswer(result, gameProfileBean.answer)) {
        rotatedImage = await ImageUtils.rotatedImage(image: image, angle: pi);
        recognitionList = await tfliteUtils?.detectImage(
            rotatedImage, paintIndex, gameProfileBean.tfResultCount, gameProfileBean.tfThreshold);
        rotatedImage.dispose();
      } else if (_specialLevels.contains(gameProfileBean.answer[0]) &&
          !isContainsAnswer(result, gameProfileBean.answer)) {
        //针对特殊关卡作30度旋转处理
        for (var i = 1; i < 7; i++) {
          rotatedImage = await ImageUtils.rotatedImage(image: image, angle: i * pi / 6);
          recognitionList = await tfliteUtils?.detectImage(
              rotatedImage, paintIndex, gameProfileBean.tfResultCount, gameProfileBean.tfThreshold);
          result = recognitionList.item1.map((result) => result['label']).toList().cast();
          if (isContainsAnswer(result, gameProfileBean.answer)) {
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

  static bool isContainsAnswer(List result, List<String> answer) {
    bool isContains;

    for (String answer in answer) {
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

  static String getErrorHitText(
      List result, List allResult, GameModel model, GameLevelTitleModel levelTitleModel, BuildContext context) {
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

    var isAllContain = isContainsAnswer(filterResult, model.gameProfile.answer);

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
        if (levelTitleModel.minErrorIndex == null) {
          errorText = S.of(context).almostRight;
        } else if (minIndex < 0.001) {
          errorText = S.of(context).furtherAwayFromTheAnswer;
        } else {
          if (minIndex < levelTitleModel.minErrorIndex) {
            errorText = S.of(context).furtherAwayFromTheAnswer;
          } else {
            errorText = S.of(context).almostRight;
          }
        }
        debugPrint("index --> $index minIndex --> $minIndex  model index --> ${levelTitleModel.minErrorIndex}");
      }
      levelTitleModel.minErrorIndex = minIndex;
    } else {
      errorText = S.of(context).HowIsThatPossible;
    }
    return errorText;
  }

  static String getErrorHitText2(
      List result, List allResult, GameModel model, GameLevelTitleModel levelTitleModel, BuildContext context) {
    //最接近区间的起点
    int i = result.length;
    //最接近区间的终点
    int j = i + 15;
    int minIndex;

    String errorText;

    var filterResult = allResult.map((result) => result['label']).toList().cast();

    ///先判断所有选项是否包含答案
    var isAllContain = isContainsAnswer(filterResult, model.gameProfile.answer);
    //是否是乱涂乱画
    var isSquiggle = isContainsAnswer(result, ['squiggle']) && model.gameDrawTipModel.drawStrokeNum > 3;
    if (isSquiggle) {
      errorText = S.of(context).iDontUnderstandPleaseClearIt;
    } else {
      if (isAllContain) {
        ///找到答案里最接近的位置
        minIndex = findResultMinIndex(filterResult, model.gameProfile.answer);

        var isContain = isContainsAnswer(filterResult.sublist(i, j), model.gameProfile.answer);
        if (isContain) {
          errorText = S.of(context).PoorLittle;
        } else {
          if (levelTitleModel.minErrorIndex == null) {
            errorText = S.of(context).almostRight;
          } else {
            if (minIndex > levelTitleModel.minErrorIndex) {
              errorText = S.of(context).furtherAwayFromTheAnswer;
            } else {
              errorText = S.of(context).almostRight;
            }
          }
          levelTitleModel.minErrorIndex = minIndex;
        }
      } else {
        errorText = S.of(context).HowIsThatPossible;
      }
    }
    return errorText;
  }

  static String getErrorHitText3(
      List result, List allResult, GameModel model, GameLevelTitleModel levelTitleModel, BuildContext context) {
    //最接近区间的起点
    int i = result.length;

    double minIndex;

    String errorText;
    debugPrint("pre allResult --> ${allResult.length} result --> $allResult");

    var filterResult = allResult.map((result) => result['label']).toList().cast();

    debugPrint("next allResult --> ${filterResult.length} result --> $allResult");

    //最接近区间的终点
    int j = i + (filterResult.length ~/ 3);

    var isAllContain = isContainsAnswer(filterResult, model.gameProfile.answer);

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
      levelTitleModel.minErrorIndex = minIndex;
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

  static void saveLightBulbCount(int count, {int customsPass}) async {
    var spUtil = await SpUtil.instance;
    if (customsPass == null) {
      spUtil.putInt(SharedPreferencesKeys.lightBulbCount, count);
      return;
    }
    if (customsPass == spUtil.get(SharedPreferencesKeys.customsPass) ?? 0) {
      spUtil.putInt(SharedPreferencesKeys.lightBulbCount, count);
    }
  }

  static Future<int> getLightBulbCount() async {
    var spUtil = await SpUtil.instance;
    var count = spUtil.getInt(SharedPreferencesKeys.lightBulbCount);
    return count ?? hintCountConfig;
  }

  static bool isFlrAnimation(String name) {
    var last = name.split(".").last;
    if (last == "flr") {
      return true;
    }
    return false;
  }

  static String replaceEffect(String effect) {
    return effect.replaceAll("normal", "correct");
  }
}
