import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';

class MaterialView extends StatelessWidget {
  final BaseGameBean _baseBean;

  final bool isGameCorrect;

  final GameModel? model;

  final Key? key;

  MaterialView(this._baseBean, this.isGameCorrect, {this.model, this.key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var animationEffect;

    if (_baseBean is GameProfileBean) {
      animationEffect = (_baseBean as GameProfileBean).animationEffect;
    } else if (_baseBean is EraseBean) {
      animationEffect = (_baseBean as EraseBean).animationEffect;
    }

    return GameHelper.isFlrAnimation(animationEffect)
        ? FlareActor(
            animationEffect,
            alignment: Alignment.center,
            fit: BoxFit.cover,
            animation: isGameCorrect ? "2" : "1",
            antialias: true,
          )
        : SizedBox.expand(
            child: Image.asset(
              _getEffectName(context, animationEffect),
              fit: BoxFit.cover,
              alignment: Alignment.center,
            ),
          );
  }

  String _getEffectName(BuildContext context, String animationEffect) {
    if (model != null && isGameCorrect && !model!.isEraseMode && model!.baseDrawGame()!.multipleAnswerModel!.multipleAnswer != null) {
      return model!.baseDrawGame()!.multipleAnswerModel!.multipleAnswer!.correctEffect!;
    } else {
      if (!isGameCorrect) {
        // 预加载正确的图
        precacheImage(AssetImage(GameHelper.replaceEffect(animationEffect)), context);
      }

      return isGameCorrect ? GameHelper.replaceEffect(animationEffect) : animationEffect;
    }
  }
}
