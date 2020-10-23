import 'package:bestBrain/pages/home_page/child/pet_level_progress.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';

class HomePet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Align(
          alignment: Alignment.bottomCenter,
          child: FractionallySizedBox(
            widthFactor: 1,
            heightFactor: 0.578,
            child: PetPot(),
          ),
        ),
        Align(
          alignment: Alignment.center,
          child: PetWidget(
            showPotFore: true,
          ),
        ),
        Align(
          alignment: Alignment(0, -0.2),
          child: PetLevelProgress(),
        ),
      ],
    );
  }
}
