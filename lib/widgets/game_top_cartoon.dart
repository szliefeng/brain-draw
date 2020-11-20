import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/pet_anim_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'pet_anim_controller.dart';

class GameTopCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector2<PetModel, GlobalModel, Tuple2>(
        builder: (_, tuple, child) {
          var isComplete = tuple.item1;
          var isShowCartoon = tuple.item2;

          if (isComplete != true || !isShowCartoon) {
            return SizedBox.shrink();
          } else {
            return _Pet();
          }
        },
        selector: (_, model, globalModel) => Tuple2(model.isComplete, globalModel.isShowCartoon),
      ),
    );
  }
}

class _Pet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final model = Provider.of<GameModel>(context, listen: false);

    return Transform.translate(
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
                  onTap: () => PageConfig.instance.popToHomePetEdit(context),
                  child: SizedBox(
                    width: 100.w,
                    child: PetAnimWidget(
                      controller: PetDuckAnimController(
                        Provider.of<PetModel>(context, listen: false),
                        getBrandIndex: () {
                          var index = 0;
                          if (model.isGameStatusCorrect || model.gameProfile == null) {
                            index = 0;
                          } else {
                            index = model.gameProfile.isScopeDetection ? 3 : 2;
                          }
                          return index;
                        },
                      ),
                    ),
                  ),
                ),
              ),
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
                  selector: (_, model) => model.isGameStatusCorrect,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
