import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_speak_tip.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_egg.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_level_progress.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:bestBrain/widgets/random_translate.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_pet.dart';
import 'pet_continue.dart';

class HomePetContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360.tws_1_5,
      height: 460.tws_1_5,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          ScaleTransition(
            scale: CurvedAnimation(parent: Provider.of<HomeModel>(context, listen: false).petEditController, curve: Curves.ease, reverseCurve: Curves.easeInCubic)
                .drive(Tween<double>(begin: 0.81, end: 1)),
            alignment: Alignment(0, -0.35),
            child: _PetOrEgg(),
          ),
          // Align(
          //   alignment: Alignment.topCenter,
          //   child: PetLevelProgress(),
          // ),
          // Align(
          //   alignment: Alignment.topCenter,
          //   child: PetContinue(),
          // ),
        ],
      ),
    );
  }
}

class _PetOrEgg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      builder: (_, isComplete, child) {
        if (isComplete == null) return SizedBox.shrink();

        return Stack(
          alignment: Alignment.center,
          children: <Widget>[
            //蛋
            if (!isComplete)
              PetEgg(),
            //宠物
            if (isComplete)
              Transform.translate(
                offset: Offset(0, 50.tws_1_5),
                child: Transform.scale(
                  scale: 0.72,
                  alignment: Alignment.topCenter,
                  child: RandomTranslate(
                    child: HomePet(),
                  ),
                ),
              ),
            if(isComplete)
              HomePetSpeakTip(),
          ],
        );
      },
      selector: (_, model) => model.isComplete,
    );
  }
}
