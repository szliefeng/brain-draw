import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/pages/home_page/child/pet_level_progress.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
          PetImageBubble(),
        ],
      ),
    );
  }
}

class _PetAndPot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: <Widget>[
        Transform.translate(
          offset: Offset(0, convertTableWidth(context, 125.5)),
          child: PetPot(),
        ),
        PetWidget(),
        Transform.translate(
          offset: Offset(0, convertTableWidth(context, 88.5)),
          child: PetPotFore(),
        ),
      ],
    );
  }
}
