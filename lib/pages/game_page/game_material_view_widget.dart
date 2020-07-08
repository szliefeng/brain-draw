
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameMaterialViewWidget extends StatefulWidget {
  GameMaterialViewWidget({Key key}) : super(key: key);

  @override
  _GameMaterialViewWidgetState createState() => _GameMaterialViewWidgetState();
}

class _GameMaterialViewWidgetState extends State<GameMaterialViewWidget> {
  bool _isFlrAnimation(String name) {
    var last = name.split(".").last;
    if (last == "flr") {
      return true;
    }
    return false;
  }

  String replaceEffect(String effect) {
    return effect.replaceAll("normal", "correct");
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameModel>(builder: (context, model, child) {
      //TODO 有些关卡要播放一次震动
//      if (model.isShowHitAnimation() && isRelease) {
//        MusicPlayUtil.onceVibration(context);
//      }
      return AnimatedSwitcher(
        key: model.gameEffectKey,
        transitionBuilder: (child, transitions) {
          return MySlideTransition(
            child: child,
            direction: AxisDirection.left,
            position: transitions,
          );
        },
        duration: Duration(milliseconds: 250),
        child: model.gameProfile?.animationEffect == null
            ? SizedBox.shrink()
            : Container(
          alignment: Alignment.center,
          key: ValueKey("level ${model.customsPass}"),
          child: _isFlrAnimation(model.gameProfile?.animationEffect)
              ? FlareActor(
            model.gameProfile?.animationEffect,
            alignment: Alignment.center,
            fit: BoxFit.contain,
            animation: model.isGameStatusCorrect ? "2" : "1",
          )
              : AnimatedSwitcher(
            duration: Duration(milliseconds: 150),
            transitionBuilder: (child, transitions) {
              return FadeTransition(
                opacity: transitions,
                child: child,
              );
            },
            child: Container(
              key: ValueKey(model.isGameStatusCorrect
                  ? replaceEffect(model.gameProfile?.animationEffect)
                  : model.gameProfile?.animationEffect),
              child: Image.asset(
                  model.isGameStatusCorrect
                      ? replaceEffect(model.gameProfile?.animationEffect)
                      : model.gameProfile?.animationEffect,
                  fit: BoxFit.contain,
                  gaplessPlayback: true,
                  alignment: Alignment.center),
            ),
          ),
        ),
      );
    });
  }
}