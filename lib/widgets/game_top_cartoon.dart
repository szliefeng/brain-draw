import 'dart:async';
import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/widgets/clothes_upgrade_effect.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:bestBrain/widgets/pet_anim_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

import 'pet_anim_controller.dart';

class GameTopCartoon extends StatelessWidget {
  const GameTopCartoon({this.getBrandIndex, this.isGamePage = false, this.isLeaving = false});

  final GetBrandIndex? getBrandIndex;

  final bool isGamePage;

  final bool? isLeaving;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<PetModel, bool?>(
        builder: (_, isComplete, child) {
          if (isComplete != true) {
            return SizedBox.shrink();
          } else {
            return _Pet(
              getBrandIndex: getBrandIndex,
              isGamePage: isGamePage,
              isLeaving: isLeaving,
            );
          }
        },
        selector: (_, model) => model.isComplete,
      ),
    );
  }
}

class _Pet extends StatefulWidget {
  const _Pet({this.getBrandIndex, this.isGamePage = false, this.isLeaving});

  final GetBrandIndex? getBrandIndex;

  final bool isGamePage;

  final bool? isLeaving;

  @override
  __PetState createState() => __PetState();
}

class __PetState extends State<_Pet> {
  bool _isShowPet = false;
late   Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(350.milliseconds, () {
      setState(() {
        _isShowPet = true;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isShow = _isShowPet && widget.isLeaving == true;

    return AnimatedSwitcher(
      duration: 500.milliseconds,
      transitionBuilder: (child, builder) => MySlideTransition(position: builder, direction: isShow ? AxisDirection.right : AxisDirection.left, child: child),
      child: isShow
          ? Stack(
              clipBehavior:Clip.none,
              //overflow: Overflow.visible,
              children: [
                ClipRect(
                  child: Transform.translate(
                    offset: Offset(-40.w, 0.w),
                    child: Transform.rotate(
                      angle: pi / 5,
                      child: Container(
                        width: 120.w,
                        height: 130.w,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Align(
                              alignment: Alignment.centerLeft,
                              child: InkWell(
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  if (widget.isGamePage) {
                                    Provider.of<GameLevelTitleModel>(context, listen: false).showSpeak();
                                  } else {
                                    PageConfig.instance.popToHomePet(context);
                                  }
                                },
                                child: SizedBox(
                                  width: 100.w,
                                  child: PetAnimWidget(
                                    controller: PetDuckAnimController(
                                      Provider.of<PetModel>(context, listen: false),
                                      getBrandIndex: widget.getBrandIndex ?? null,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            if (widget.isGamePage)
                              Align(
                                alignment: Alignment.topRight,
                                child: Selector<GameModel, bool>(
                                  builder: (_, isCorrect, child) => Visibility(
                                    visible: !isCorrect,
                                    child: InkWell(
                                      splashColor: Colors.transparent,
                                      highlightColor: Colors.transparent,
                                      onTap: () {
                                        Provider.of<GameModel>(context, listen: false).onAnswerTip();
                                      },
                                      child: Container(
                                        width: 55.w,
                                        height: 75.w,
                                      ),
                                    ),
                                  ),
                                  selector: (_, model) => model.baseGame.isCorrect,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                // 衣服升级效果
                Positioned(
                  left: -30.w,
                  top: 12.w,
                  child: ClothesUpgradeEffect(),
                ),
              ],
            )
          : SizedBox.shrink(),
    );
  }
}
