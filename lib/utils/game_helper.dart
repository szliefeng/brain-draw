import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/dialog/reward_light_dialog/reward_light_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/widgets/reward_light_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameHelper {
  ///原素材的宽
  static final double materialWidth = 360;

  ///原素材的高
  static final double materialHeight = 430;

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
      if(pass == defaultPasss){
        sp.putInt(SharedPreferencesKeys.customsPass, customsPass);
      }
    } else {
      customsPass = defaultPasss + 1;
      sp.putInt(SharedPreferencesKeys.customsPass, customsPass);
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

  static void showDefaultRewardDialog(BuildContext context, int customsPass) async {
    if (customsPass == 2 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showDefaultReward)) {
      showRewardLightDialog(context, count: Provider.of<RemoteConfigModel>(context, listen: false).defaultsRewardedNum);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showDefaultReward);
    }
  }

  static void showAddLight(BuildContext context, VoidCallback onNext, {int count = 2}) {
    OverlayEntry addLightOverlayEntry;

    addLightOverlayEntry = OverlayEntry(
      builder: (_) => Center(
        child: RewardLightAnimGroup(
          count: count,
          onUpdate: () {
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
}
