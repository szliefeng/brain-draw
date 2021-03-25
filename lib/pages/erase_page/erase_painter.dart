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
  Rect _gameContainerRect;
  AnimationController _controller;
  Animation _tipAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(seconds: 1));
    _tipAnimation = Tween<double>(begin: 1.0, end: 0).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
    _tipAnimation.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller.forward();
      }
    });

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      setState(() {
        RenderBox box = GameModel.gameEffectKey.currentContext.findRenderObject();
        var offset = box.localToGlobal(Offset.zero);
        _gameContainerRect = Rect.fromLTWH(offset.dx, offset.dy, box.size.width, box.size.height);
      });
    });
  }

  Future<Map<EraseItem, ui.Image>> _getEraseImageMap(EraseBean eraseBean) async {
    Map<EraseItem, ui.Image> map = {};
    for (var item in eraseBean.eraseItemList) {
      if (item.isErase && !GameHelper.isFlrAnimation(item.animationEffect)) {
        // 可擦 并且不是flr
        var image = await ImageUtils.getImageAsset(item.animationEffect);
        map.putIfAbsent(item, () => image);
      }
    }

    return map;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      key: ErasePainterModel.paintKey,
      fit: StackFit.expand,
      children: [
        Selector<GameModel, Tuple5>(
          selector: (_, model) => Tuple5(model.customsPass, model.baseGame.isCorrect, model.baseGame.baseBean, model.eraseDrawImpl()?.showMask ?? false, model.isEraseMode),
          builder: (_, tuple, child) {
            int customsPass = tuple.item1;
            bool isCorrect = tuple.item2;
            BaseGameBean gameBean = tuple.item3;
            bool showMask = tuple.item4;
            bool isEraseMode = tuple.item5;

            bool isEmpty = isCorrect || !showMask || !isEraseMode;
            if (isEmpty) {
              child = SizedBox.shrink();
            } else {
              /// 擦除关卡
              EraseBean eraseBean = gameBean as EraseBean;

              if (_gameContainerRect == null) {
                child = SizedBox.shrink();
              } else {
                child = FutureBuilder<Map<EraseItem, ui.Image>>(
                  future: _getEraseImageMap(gameBean as EraseBean),
                  initialData: null,
                  builder: (context, snap) {
                    if (snap.data == null || _gameContainerRect == null) return SizedBox.shrink();

                    return MultiProvider(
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

                            return ErasePaint(_gameContainerRect, snap.data, _tipAnimation, eraseBean);
                          },
                          selector: (_, model, paintModel) => model.eraseDrawImpl().hintCount == 0 && !paintModel.isPainting,
                        ),
                      ),
                    );
                  },
                );
              }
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
        Selector<GameModel, RectScope>(
          builder: (_, rect, child) => Positioned(
            left: (rect?.left ?? 0) + (_gameContainerRect?.left ?? 0),
            top: (rect?.top ?? 0) + (_gameContainerRect?.top ?? 0),
            child: EraseHook(),
          ),
          selector: (_, model) => model.eraseBean?.hookScope,
        ),
      ],
    );
  }
}

class ErasePaint extends StatelessWidget {
  final Rect gameContainerRect;
  final Map<EraseItem, ui.Image> eraseImageMap;
  final Animation tipAnimation;
  final EraseBean eraseBean;

  ErasePaint(this.gameContainerRect, this.eraseImageMap, this.tipAnimation, this.eraseBean);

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

            model.setPaintOffset(Offset(penModel.brushBean.width * 0.2, -penModel.brushBean.height * 0.4));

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
              gameModel.eraseDrawImpl().answerCorrect();
            }

            model.reset();
          },
          onPointerCancel: (event) async {
            penModel.logic.hide();
            model.onPointCancel(event);

            if (await identifyModel.getIdentifyPixes()) {
              //过关
              gameModel.eraseDrawImpl().answerCorrect();
            }

            model.reset();
          },
          child: Stack(
            fit: StackFit.expand,
            children: eraseBean.eraseItemList
                .map((item) {
                  if (item.isErase && !GameHelper.isFlrAnimation(item.animationEffect)) {
                    // 可擦图片或动效  不是flr
                    return EraseItemPaint(
                      image: eraseImageMap[item],
                      drawRect: gameContainerRect,
                      tipAnimation: item.eraseType == EraseType.Correct ? tipAnimation : null,
                      eraseItem: item,
                    );
                  } else if (GameHelper.isFlrAnimation(item.animationEffect)) {
                    // 不可擦flr
                    return Positioned(
                      left: gameContainerRect.left,
                      top: gameContainerRect.top,
                      width: gameContainerRect.width,
                      height: gameContainerRect.height,
                      child: FlareActor(
                        item.animationEffect,
                        alignment: Alignment.center,
                        fit: BoxFit.cover,
                        animation: 'd',
                        antialias: false,
                      ),
                    );
                  } else {
                    // 不可擦图片
                    return Positioned(
                      left: gameContainerRect.left,
                      top: gameContainerRect.top,
                      width: gameContainerRect.width,
                      height: gameContainerRect.height,
                      child: Image.asset(
                        item.animationEffect,
                        fit: BoxFit.cover,
                        alignment: Alignment.center,
                      ),
                    );
                  }
                })
                .toList()
                .cast<Widget>(),
          ),
        ),
      ),
      selector: (_, model) => model.lock,
    );
  }
}
