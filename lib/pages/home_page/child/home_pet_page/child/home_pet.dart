import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_level_progress.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_egg.dart';
import 'package:bestBrain/widgets/pet_pot.dart';
import 'package:bestBrain/widgets/pet_pot_fore.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pet_continue.dart';
import 'pet_image_bubble.dart';

class HomePet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 360),
      height: convertTableWidth(context, 360),
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          ScaleTransition(
            scale: CurvedAnimation(parent: Provider.of<HomeModel>(context, listen: false).petEditController, curve: Curves.ease, reverseCurve: Curves.easeInCubic)
                .drive(Tween<double>(begin: 0.81, end: 1)),
            child: _PetAndPot(),
          ),
          Align(
            alignment: Alignment(0, -0.65),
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

class _PetAndPot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      builder: (_, isComplete, child) {
        if (isComplete == null) return SizedBox.shrink();

        return Stack(
          alignment: Alignment.center,
          children: <Widget>[
            Transform.translate(
              offset: Offset(0, convertTableWidth(context, 125.5)),
              child: Transform.scale(
                scale: 1.54,
                alignment: Alignment.topCenter,
                child: isComplete ? PetPot() : PetEgg(),
              ),
            ),
            if (isComplete) PetWidget(),
            if (isComplete)
              Transform.translate(
                offset: Offset(0, convertTableWidth(context, 88.5)),
                child: PetPotFore(),
              ),
          ],
        );
      },
      selector: (_, model) => model.isComplete,
    );
  }
}
