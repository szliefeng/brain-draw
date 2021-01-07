import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';

class MaterialView extends StatelessWidget {
  final GameProfileBean _gameProfileBean;

  final bool isGameCorrect;

  final GameModel model;

  final Key key;

  MaterialView(this._gameProfileBean, this.isGameCorrect, {this.model, this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GameHelper.isFlrAnimation(_gameProfileBean?.animationEffect)
        ? FlareActor(
            _gameProfileBean?.animationEffect,
            alignment: Alignment.center,
            fit: BoxFit.cover,
            animation: isGameCorrect ? "2" : "1",
            antialias: false,
          )
        : AnimatedSwitcher(
            duration: Duration(milliseconds: 150),
            transitionBuilder: (child, transitions) {
              return FadeTransition(
                opacity: transitions,
                child: child,
              );
            },
            child: SizedBox.expand(
              key: ValueKey(_getEffectName()),
              child: Image.asset(
                _getEffectName(),
                fit: BoxFit.cover,
                gaplessPlayback: true,
                alignment: Alignment.center,
              ),
            ),
          );
  }

  String _getEffectName() {
    if (model != null && isGameCorrect && !model.isEraseMode && model.normalDraw().multipleAnswerModel.multipleAnswer != null) {
      return (model.baseDraw as BaseDrawGame).multipleAnswerModel.multipleAnswer.correctEffect;
    } else {
      return isGameCorrect
          ? GameHelper.replaceEffect(_gameProfileBean?.animationEffect)
          : _gameProfileBean?.animationEffect;
    }
  }
}
