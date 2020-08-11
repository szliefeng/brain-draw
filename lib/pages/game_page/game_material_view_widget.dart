import 'package:bestBrain/model/bean/game_profile_bean.dart';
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
  @override
  Widget build(BuildContext context) {
    return Consumer<GameModel>(builder: (context, model, child) {
      //TODO 有些关卡要播放一次震动
//      if (model.isShowHitAnimation() && isRelease) {
//        MusicPlayUtil.onceVibration(context);
//      }
      return model.gameProfile?.animationEffect == null
          ? Container(
              key: model.gameEffectKey,
              alignment: Alignment.center,
              padding: EdgeInsets.all(30),
              child: model.userDrawImage == null ? null :Image.memory(model.userDrawImage),
            )
          : AnimatedSwitcher(
              key: model.gameEffectKey,
              transitionBuilder: (child, transitions) {
                return MySlideTransition(
                  child: child,
                  direction: AxisDirection.left,
                  position: transitions,
                );
              },
              duration: Duration(milliseconds: 250),
              child: Container(
                  alignment: Alignment.center,
                  key: ValueKey("level ${model.customsPass}"),
                  child: MaterialView(model.gameProfile, model.isGameStatusCorrect)),
            );
    });
  }
}

class MaterialView extends StatefulWidget {
  final GameProfileBean _gameProfileBean;

  final bool isGameCorrect;

  final bool isPause;

  MaterialView(this._gameProfileBean, this.isGameCorrect, {this.isPause = false});

  @override
  _MaterialViewState createState() => _MaterialViewState();
}

class _MaterialViewState extends State<MaterialView> {
  bool _isFlrAnimation(String name) {
    var last = name.split(".").last;
    if (last == "flr") {
      return true;
    }
    return false;
  }

  String _replaceEffect(String effect) {
    return effect.replaceAll("normal", "correct");
  }

  @override
  Widget build(BuildContext context) {
    return _isFlrAnimation(widget._gameProfileBean?.animationEffect)
            ? FlareActor(
                widget._gameProfileBean?.animationEffect,
                alignment: Alignment.center,
                fit: BoxFit.contain,
                isPaused: widget.isPause,
                animation: widget.isGameCorrect ? "2" : "1",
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
                  key: ValueKey(widget.isGameCorrect
                      ? _replaceEffect(widget._gameProfileBean?.animationEffect)
                      : widget._gameProfileBean?.animationEffect),
                  child: Image.asset(
                      widget.isGameCorrect
                          ? _replaceEffect(widget._gameProfileBean?.animationEffect)
                          : widget._gameProfileBean?.animationEffect,
                      fit: BoxFit.contain,
                      gaplessPlayback: true,
                      alignment: Alignment.center),
                ),
              );
  }
}
