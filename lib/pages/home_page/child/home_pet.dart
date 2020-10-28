import 'package:bestBrain/pages/home_page/child/pet_level_progress.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';

class HomePet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 360),
      height: convertTableWidth(context, 360),
      child: Stack(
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
            alignment: Alignment(0, -0.65),
            child: PetLevelProgress(),
          ),
          Align(
            alignment: Alignment(0.75, 0.15),
            child: _ImageBubble(),
          ),
        ],
      ),
    );
  }
}

class _ImageBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcPetBubble,
      width: convertTableWidth(context, 73),
    );
  }
}
