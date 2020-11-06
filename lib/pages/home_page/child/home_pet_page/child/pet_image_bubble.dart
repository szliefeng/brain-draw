import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'home_pet_change_anim.dart';

class PetImageBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, Tuple2>(
      builder: (_, tuple, child) {
        if (tuple.item1 == null) return SizedBox.shrink();

        if (tuple.item1) {
          return Align(
            alignment: tuple.item2 ? Alignment(0.7, 0.2) : Alignment(0.6, -1),
            child: _ImageBubble(),
          );
        } else {
          return Align(
            alignment: Alignment(0.75, 0.15),
            child: _ImageBubble(),
          );
        }
      },
      selector: (_, model) => Tuple2(model.isComplete, model.selectDecorationMap[PET_POT]?.image == R.assetsImagesPetPotDef),
    );
  }
}

class _ImageBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetScaleAnim(
      tween: Tween<double>(begin: 1, end: 0),
      alignment: Alignment(-0.5, 1),
      child: Image.asset(
        R.assetsImagesIcPetBubble,
        width: convertTableWidth(context, 73),
      ),
    );
  }
}
