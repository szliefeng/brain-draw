import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/widgets/pet_anim_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

import 'pet_anim_controller.dart';

class GameTopCartoon extends StatelessWidget {

  const GameTopCartoon({this.getBrandIndex, this.isGamePage = false});

  final GetBrandIndex getBrandIndex;

  final bool isGamePage;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<PetModel, bool>(
        builder: (_, isComplete, child) {
          if (isComplete != true) {
            return SizedBox.shrink();
          } else {
            return _Pet(getBrandIndex: getBrandIndex, isGamePage: isGamePage,);
          }
        },
        selector: (_, model) => model.isComplete,
      ),
    );
  }
}

class _Pet extends StatelessWidget {

  const _Pet({this.getBrandIndex, this.isGamePage = false});

  final GetBrandIndex getBrandIndex;

  final bool isGamePage;

  @override
  Widget build(BuildContext context) {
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
                  onTap: () {
                    if (isGamePage) {
                      Provider.of<GameLevelTitleModel>(context, listen: false).showSpeak();
                    } else {
                      PageConfig.instance.popToHomePetEdit(context);
                    }
                  },
                  child: SizedBox(
                    width: 100.w,
                    child: PetAnimWidget(
                      controller: PetDuckAnimController(
                        Provider.of<PetModel>(context, listen: false),
                        getBrandIndex: getBrandIndex ?? null,
                      ),
                    ),
                  ),
                ),
              ),
              if(isGamePage)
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
