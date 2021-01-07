import 'dart:math';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/child/game_normal_container.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'package:flutter_screenutil/size_extension.dart';

class GameContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);

    return SafeArea(
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.only(top: 90.w, bottom: min(100.0.w, MediaQuery.of(context).size.height / 7) + 10.0.w + (bottomAdHeight)),
        child: Selector<GameModel, Tuple3>(
            builder: (_, tuple, child) {
              int customsPass = tuple.item1;
              GameProfileBean gameProfileBean = tuple.item2;
              String animationEffect = gameProfileBean?.animationEffect;
              final bool isErase = gameProfileBean?.isErase;
              bool isGameStatusCorrect = tuple.item3;

              Widget child;

              if (animationEffect != null) {
                child = GameNormalContainer(
                  key: ValueKey("${customsPass}_${gameProfileBean.umentTag}"),
                  gameProfileBean: gameProfileBean,
                  isGameStatusCorrect: isGameStatusCorrect,
                  model: model,
                );
              } else {
                return SizedBox.shrink();
              }

              if (isErase == true) {
                return child;
              }

              return AnimatedSwitcher(
                key: GameModel.gameEffectKey,
                transitionBuilder: (child, transitions) {
                  return MySlideTransition(
                    child: child,
                    direction: AxisDirection.left,
                    position: transitions,
                  );
                },
                duration: Duration(milliseconds: 250),
                child: child,
              );
            },
            selector: (_, model) => Tuple3(model.customsPass, model.gameProfile, model.baseDraw.isCorrect)),
      ),
    );
  }
}
