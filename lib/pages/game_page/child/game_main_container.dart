import 'dart:math';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controller.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GameMainContainer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);

    return SafeArea(
      child: IgnorePointer(
        child: Container(
          alignment: Alignment.center,
          margin: EdgeInsets.only(top: 90.w, bottom: min(100.0.w, MediaQuery.of(context).size.height / 7) + 10.0.w + (bottomAdHeight)),
          child: Selector<GameModel, Tuple3>(
              key: GameModel.gameEffectKey,
              builder: (_, tuple, child) {
                int customsPass = tuple.item1;
                bool isGameStatusCorrect = tuple.item2;
                BaseGameBean baseBean = tuple.item3;

                var animationEffect;
                if (baseBean is GameProfileBean) {
                  animationEffect = baseBean.animationEffect;
                } else if (baseBean is EraseBean) {
                  animationEffect = baseBean.animationEffect;
                }

                //未加载
                if (animationEffect == null) {
                  return SizedBox.shrink();
                }

                //是多模式混合时
                if (model.multiModeHelper.isMultiMode) {
                  var animationName = isGameStatusCorrect ? '${model.multiModeHelper.schedule + 2}' : '${model.multiModeHelper.schedule + 1}';
                  return MultiModeMaterialView(imageName: animationEffect, animationName: '$animationName');
                }

                debugPrint('不是多模式混合');

                /// EraseMode  isCorrect切换的时候需要刷新
                /// 其他模式  有左右转场效果  isCorrect切换的时候不需要刷新
                var key = model.isEraseMode ? ValueKey(tuple) : ValueKey('${customsPass}_${baseBean.umentTag}');

                final child = GameNormalContainer(
                  key: key,
                  baseBean: baseBean,
                  isGameStatusCorrect: isGameStatusCorrect,
                  model: model,
                );

                if (model.isEraseMode) {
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
      ),
    );
  }
}

class GameNormalContainer extends StatelessWidget {
  final BaseGameBean baseBean;
  final bool isGameStatusCorrect;
  final GameModel model;

  GameNormalContainer({@required this.baseBean, @required this.isGameStatusCorrect, this.model, Key key}) : super(key: key);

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

class MultiModeMaterialView extends StatefulWidget {
  const MultiModeMaterialView({this.imageName, this.animationName});

  final String imageName;
  final String animationName;

  @override
  _MultiModeMaterialViewState createState() => _MultiModeMaterialViewState();
}

class _MultiModeMaterialViewState extends State<MultiModeMaterialView> {
  FlareControls _controller;

  @override
  void initState() {
    super.initState();
    _controller = FlareControls();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.animationName != "1") {
      _controller.play(widget.animationName);
    }

    return AspectRatio(
      aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
      child: FlareActor(
        widget.imageName,
        alignment: Alignment.center,
        fit: BoxFit.cover,
        animation: "1",
        antialias: false,
        controller: _controller,
      ),
    );
  }
}
