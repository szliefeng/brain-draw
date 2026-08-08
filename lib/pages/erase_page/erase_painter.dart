import 'dart:math';
import 'dart:ui' as ui;

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_pen_model.dart';
import 'package:bestBrain/pages/erase_page/erase_hook.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'erase_item_painter.dart';

class EraseSelector extends StatefulWidget {
  @override
  _EraseSelectorState createState() => _EraseSelectorState();
}

class _EraseSelectorState extends State<EraseSelector> with SingleTickerProviderStateMixin {
late   AnimationController _controller;
late   Animation _tipAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _tipAnimation = Tween<double>(begin: 1.0, end: 0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut, reverseCurve: Curves.easeIn));
    _tipAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Selector<GameModel, Tuple5>(
          selector: (_, model) => Tuple5(model.customsPass, model.baseGame.isCorrect, model.baseGame.baseBeanOrNull, model.eraseDrawImpl()?.showMask ?? false, model.isEraseMode),
          builder: (_, tuple, child) {
            int customsPass = tuple.item1;
            bool isCorrect = tuple.item2;
            BaseGameBean? gameBean = tuple.item3;
            bool showMask = tuple.item4;
            bool isEraseMode = tuple.item5;

            bool isEmpty = isCorrect || !showMask || !isEraseMode;
            if (isEmpty || gameBean == null) {
              child = SizedBox.shrink();
            } else {
              /// 擦除关卡
              EraseBean eraseBean = gameBean as EraseBean;

              child = MultiProvider(
                providers: [
                  ChangeNotifierProvider(create: (_) => EraseIdentifyModel()),
                  ChangeNotifierProvider(create: (_) => ErasePainterModel()),
                ],
                child: Builder(
                  builder: (_) => Selector2<GameModel, ErasePainterModel, bool>(
                    builder: (_, isShowTip, child) {
                      // 提示的时候 没有播动画 就开始播动画
                      if (isShowTip && !_controller.isAnimating) _controller.forward();
                      // 在播动画 并且不提示 先复位 再停止动画
                      if (_controller.isAnimating && !isShowTip) {
                        _controller.reset();
                        _controller.stop();
                      }

                      return ErasePaint(_tipAnimation, eraseBean);
                    },
                    selector: (_, model, paintModel) => model.eraseDrawImpl()!.hintCount == 0 && !paintModel.isPainting,
                  ),
                ),
              );
            }

            child = Container(
              key: ValueKey('${customsPass}_${gameBean?.umentTag}'),
              child: child,
            );

            return AnimatedSwitcher(
              transitionBuilder: (child, transitions) {
                return MySlideTransition(
                  child: child,
                  direction: AxisDirection.left,
                  position: transitions,
                );
              },
              duration: Duration(milliseconds: isEmpty ? 0 : 250),
              child: child,
            );
          },
        ),

        /// 组合关卡的时候 显示对勾
        Selector<GameModel, Tuple2>(
          builder: (_, tuple, child) {
            var hookScope = tuple.item1;
            var gameRect = tuple.item2;

            var left = (hookScope?.left ?? 0) + (gameRect?.left ?? 0);
            var top = (hookScope?.top ?? 0) + (gameRect?.top ?? 0);

            return Positioned(
              left: left.toDouble(),
              top: top.toDouble(),
              child: EraseHook(),
            );
          },
          selector: (_, model) => Tuple2(model.eraseBean?.hookScope, model.gameContainerRect),
        ),
      ],
    );
  }
}

class ErasePaint extends StatelessWidget {
  final Animation tipAnimation;
  final EraseBean eraseBean;

  ErasePaint(this.tipAnimation, this.eraseBean);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<ErasePainterModel>(context, listen: false);
    var penModel = Provider.of<GamePenModel>(context, listen: false);
    var gameModel = Provider.of<GameModel>(context, listen: false);
    var identifyModel = Provider.of<EraseIdentifyModel>(context, listen: false)..setContext(context, model, eraseBean);

    return Selector<EraseIdentifyModel, bool>(
      builder: (_, lock, child) => IgnorePointer(
        ignoring: lock,
        child: Listener(
          onPointerDown: (event) {
            penModel.logic.eraseMode();

            // model.setPaintOffset(Offset(penModel.brushBean.width / 2 * sin(pi / 6), -penModel.brushBean.width / 2 * cos(pi / 6)));
            var brushWidth = penModel.brushBean?.width ?? 0;
            model.setPaintOffset(Offset(0, -brushWidth / 2));

            model.onPointDown(event);
            if (!gameModel.baseGame.isCorrect) {
              penModel.logic.updateOffset(event.localPosition);
            }
          },
          onPointerMove: (event) {
            model.onPointMove(event);
            if (!gameModel.baseGame.isCorrect) {
              penModel.logic.updateOffset(event.localPosition);
            }
          },
          onPointerUp: (event) async {
            penModel.logic.hide();
            model.onPointUp(event);

            if (await identifyModel.getIdentifyPixes()) {
              //过关
              gameModel.eraseDrawImpl()!.answerCorrect!();
            }

            model.reset();
          },
          onPointerCancel: (event) async {
            penModel.logic.hide();
            model.onPointCancel(event);

            if (await identifyModel.getIdentifyPixes()) {
              //过关
              gameModel.eraseDrawImpl()!.answerCorrect!();
            }

            model.reset();
          },
          child: Selector<GameModel, Rect>(
            builder: (_, gameRect, child) => Stack(
              fit: StackFit.expand,
              children: eraseBean.eraseItemList
                  .map((item) {
                    if (item.isErase == true && !GameHelper.isFlrAnimation(item.animationEffect!)) {
                      // 可擦图片或动效  不是flr
                      return EraseItemPaint(
                        tipAnimation: item.eraseType == EraseType.Correct ? tipAnimation : null,
                        eraseItem: item,
                      );
                    } else if (GameHelper.isFlrAnimation(item.animationEffect!)) {
                      // 不可擦flr
                      return Positioned(
                        left: gameRect.left,
                        top: gameRect.top,
                        width: gameRect.width,
                        height: gameRect.height,
                        child: FlareActor(
                          item.animationEffect,
                          alignment: Alignment.center,
                          fit: BoxFit.cover,
                          animation: 'd',
                          antialias: true,
                        ),
                      );
                    } else {
                      // 不可擦图片
                      return Positioned(
                        left: gameRect.left,
                        top: gameRect.top,
                        width: gameRect.width,
                        height: gameRect.height,
                        child: Image.asset(
                          item.animationEffect!,
                          fit: BoxFit.cover,
                          alignment: Alignment.center,
                        ),
                      );
                    }
                  })
                  .toList()
                  .cast<Widget>(),
            ),
            selector: (_, model) => model.gameContainerRect ?? Rect.zero,
          ),
        ),
      ),
      selector: (_, model) => model.lock,
    );
  }
}
