import 'dart:math';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GameMainContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);

    return SafeArea(
      child: Container(
        alignment: Alignment.center,
        margin: EdgeInsets.only(top: 90.w, bottom: min(100.0.w, MediaQuery.of(context).size.height / 7) + 10.0.w + (bottomAdHeight)),
        child: Selector<GameModel, Tuple3>(
            key: GameModel.gameEffectKey,
            builder: (_, tuple, child) {
              int customsPass = tuple.item1;
              BaseGameBean baseBean = tuple.item3;

              var animationEffect;
              if (baseBean is GameProfileBean) {
                animationEffect = baseBean.animationEffect;
              } else if (baseBean is EraseBean) {
                animationEffect = baseBean.animationEffect;
              }

              final bool isErase = model.isEraseMode;
              bool isGameStatusCorrect = tuple.item2;

              Widget child;

              if (animationEffect != null) {
                child = GameNormalContainer(
                  key: ValueKey("${customsPass}_${baseBean.umentTag}"),
                  baseBean: baseBean,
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
            selector: (_, model) => Tuple3(model.customsPass, model.baseGame.isCorrect, model.baseGame.baseBean)),
      ),
    );
  }
}

class GameNormalContainer extends StatelessWidget {
  final BaseGameBean baseBean;
  final bool isGameStatusCorrect;
  final GameModel model;

  GameNormalContainer({@required this.baseBean, @required this.isGameStatusCorrect,this.model, Key key}): super(key: key);

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
      child: Container(
        alignment: Alignment.center,
        child: MaterialView(baseBean, isGameStatusCorrect, model: model),
      ),
    );
  }
}
