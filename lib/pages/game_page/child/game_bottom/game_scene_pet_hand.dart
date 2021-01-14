import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:supercharged/supercharged.dart';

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
  CustomAnimationControl _control;
  Curve _curve;

  @override
  void initState() {
    super.initState();
    _control = CustomAnimationControl.PLAY;
    _curve = Curves.ease;
  }

  @override
  Widget build(BuildContext context) {
    final model = Provider.of<GameSceneSwitchModel>(context, listen: false);

    return CustomAnimation<double>(
        tween: (200.w).tweenTo(0.0),
        curve: _curve,
        duration: 2.seconds,
        control: _control,
        animationStatusListener: (status) {
          debugPrint('status --> ${status}');
          if (status == AnimationStatus.completed) {
            setState(() {
              _control = CustomAnimationControl.PLAY_REVERSE_FROM_END;
              _curve = Curves.easeIn;
            });
            if (model.type == 1) {
              model.showErase = false;
            } else if (model.type == 2) {
              model.showErase = true;
            }
          } else if (status == AnimationStatus.dismissed) {
            if (model.type == 1) {
              model.startHintAnim();
            } else if (model.type == 2) {
              model.animEnd = true;
            }
          }
        },
        builder: (_, child, value) => Transform.translate(offset: Offset(0.0, value), child: child),
        child: Image.asset(R.assetsImagesGameSceneSwitchPetHand, width: 196.w, height: 197.w));
  }
}
