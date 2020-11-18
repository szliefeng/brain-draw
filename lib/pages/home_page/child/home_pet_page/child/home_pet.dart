import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/child/pet_level_progress.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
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
      width: 360.tws_1_5,
      height: 360.tws_1_5,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          ScaleTransition(
            scale: CurvedAnimation(parent: Provider.of<HomeModel>(context, listen: false).petEditController, curve: Curves.ease, reverseCurve: Curves.easeInCubic)
                .drive(Tween<double>(begin: 0.81, end: 1)),
            child: _PetAndPot(),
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

class _PetAndPot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      builder: (_, isComplete, child) {
        if (isComplete == null) return SizedBox.shrink();

        return Stack(
          alignment: Alignment.center,
          children: <Widget>[
            //花盆 蛋
            Selector<PetModel, bool>(
              builder: (_, isDefPot, child) => Transform.translate(
                offset: Offset(0, (isDefPot ? 75.5 : 125.5).tws_1_5),
                child: Transform.scale(
                  scale: 1.54,
                  alignment: Alignment.topCenter,
                  child: isComplete ? PetPot() : PetEgg(),
                ),
              ),
              selector: (_, model) => model.selectDecorationMap[PET_POT]?.image == R.assetsImagesPetPotDef,
            ),
            //宠物
            // if (isComplete)
            //   Selector<PetModel, bool>(
            //     builder: (_, isDefPot, child) => Transform.translate(
            //       offset: Offset(0, (isDefPot ? 75.5 : 125.5).tws_1_5),
            //       child: Transform.scale(
            //         scale: 1.54,
            //         alignment: Alignment.topCenter,
            //         child: PetWidget(),
            //       ),
            //     ),
            //     selector: (_, model) => model.selectDecorationMap[PET_POT]?.image == R.assetsImagesPetPotDef,
            //   ),
            if (isComplete)
              Selector<PetModel, bool>(
                builder: (_, isDefPot, child) => Transform.translate(
                  offset: Offset(0, (isDefPot ? 80 : 20).tws_1_5),
                  child: Transform.scale(
                    scale: isDefPot ? 1.0 : 0.72,
                    alignment: Alignment.topCenter,
                    child: PetWidget(),
                  ),
                ),
                selector: (_, model) => model.selectDecorationMap[PET_POT]?.image == R.assetsImagesPetPotDef,
              ),
            //花盆前景
            if (isComplete)
              Transform.translate(
                offset: Offset(0, 98.tws_1_5),
                child: PetPotFore(),
              ),
            //花盆蛋的前景
            if (isComplete)
              Transform.translate(
                offset: Offset(0, 75.5.tws_1_5),
                child: Transform.scale(
                  scale: 1.54,
                  alignment: Alignment.topCenter,
                  child: DefPetPotFore(),
                ),
              ),
          ],
        );
      },
      selector: (_, model) => model.isComplete,
    );
  }
}
