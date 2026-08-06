import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EraseHook extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameSceneSwitchModel, bool>(
      builder: (_, showHookAnim, child) => showHookAnim != null
          ? CustomAnimation(
              builder: (_, child, value) => Transform.scale(scale: value, child: child),
              tween: 0.0.tweenTo(1.0),
              curve: showHookAnim ? Curves.elasticOut : Curves.easeOutCirc,
              duration: showHookAnim ? 500.milliseconds : 250.milliseconds,
              child: Image.asset(R.assetsImagesEraseHook, width: 57.w, height: 57.w),
              control: showHookAnim ? CustomAnimationControl.playFromStart : CustomAnimationControl.playReverse,
            )
          : SizedBox.shrink(),
      selector: (_, model) => model.showHookAnim == true,
    );
  }
}
