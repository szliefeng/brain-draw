import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_egg.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_level_progress.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_pet.dart';
import 'pet_continue.dart';
import 'pet_image_bubble.dart';

class HomePetContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360.tws_1_5,
      height: 360.tws_1_5,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          ScaleTransition(
            scale: CurvedAnimation(parent: Provider.of<HomeModel>(context, listen: false).petEditController, curve: Curves.ease, reverseCurve: Curves.easeInCubic)
                .drive(Tween<double>(begin: 0.81, end: 1)),
            child: _PetOrEgg(),
          ),
          Align(
            alignment: Alignment(0, -0.8),
            child: PetLevelProgress(),
          ),
          Align(
            alignment: Alignment(0, -0.85),
            child: PetContinue(),
          ),
          PetImageBubble(),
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
              Transform.translate(
                offset: Offset(0, 125.5.tws_1_5),
                child: Transform.scale(
                  scale: 1.54,
                  alignment: Alignment.topCenter,
                  child: PetEgg(),
                ),
              ),
            //宠物
            if (isComplete)
              Transform.translate(
                offset: Offset(0, 20.tws_1_5),
                child: Transform.scale(
                  scale: 0.72,
                  alignment: Alignment.topCenter,
                  child: HomePet(),
                ),
              ),
          ],
        );
      },
      selector: (_, model) => model.isComplete,
    );
  }
}
