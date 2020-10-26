import 'package:bestBrain/pages/home_page/child/pet_level_progress.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';

class HomePet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Transform.translate(
          offset: Offset(0, convertTableWidth(context, 125.5)),
          child: PetPot(),
        ),
        PetWidget(
          showPotFore: true,
        ),
        Align(
          alignment: Alignment(0, -0.3),
          child: PetLevelProgress(),
        ),
      ],
    );
  }
}
