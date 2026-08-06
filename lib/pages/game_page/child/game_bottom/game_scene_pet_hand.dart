import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';
import 'dart:math';

class GameScenePetSelector extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameSceneSwitchModel, bool>(
        builder: (_, isShow, child) => isShow ? GameScenePetHand() : SizedBox.shrink(),
        selector: (_, model) => model.showPetHandAnim);
  }
}

class GameScenePetHand extends StatefulWidget {
  @override
  _GameScenePetHandState createState() => _GameScenePetHandState();
}

class _GameScenePetHandState extends State<GameScenePetHand> {
  late CustomAnimationControl _control;
late   Curve _curve;
late   Duration _duration;

  @override
  void initState() {
    super.initState();
    _control = CustomAnimationControl.play;
    _curve = Curves.ease;
    _duration = 900.milliseconds;
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<GameSceneSwitchModel>(context, listen: false);

    return CustomAnimation<double>(
        tween: (-3/4 * pi).tweenTo(0.0),
        curve: _curve,
        duration: _duration,
        control: _control,
        animationStatusListener: (status) {
          if (status == AnimationStatus.completed) {
            setState(() {
              _control = CustomAnimationControl.playReverseFromEnd;
              _curve = Curves.easeInOut;
              _duration = 550.milliseconds;
            });
            if (model.status == SwitchSceneStatus.drawToErase) {
              model.showErase = false;
            } else if (model.status == SwitchSceneStatus.eraseToDraw) {
              model.showErase = true;
              model.startShowTip();
              Provider.of<GameLevelTitleModel>(context, listen: false).resetHideLevelTitle();
            }
          } else if (status == AnimationStatus.dismissed) {
            model.endPetHandAnim();
            if (model.status == SwitchSceneStatus.drawToErase) {
              model.startHintAnim();
            }
          }
        },
        builder: (_, child, value) => Transform.rotate(angle: value, alignment: Alignment(4.0, -1), child: child),
        child: Image.asset(R.assetsImagesGameSceneSwitchPetHand, width: 257.w, height: 267.w));
  }
}
