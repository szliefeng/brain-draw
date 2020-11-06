import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetPotFore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null
          ? SizedBox.shrink()
          : Image.asset(
              image,
              width: convertTableWidth(context, 103),
            ),
      selector: (_, model) {
        //默认的pot不用这个前景
        if (model.selectDecorationMap[PET_POT].image == R.assetsImagesPetPotDef) return null;

        return model.selectDecorationMap[PET_POT]?.image?.replaceFirst('pet_pot', 'pet_pot_fore');
      },
    );
  }
}

class DefPetPotFore extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null
          ? SizedBox.shrink()
          : Image.asset(
              image,
              width: convertTableWidth(context, 360),
            ),
      selector: (_, model) {
        //默认的pot不用这个前景
        if (model.selectDecorationMap[PET_POT].image == R.assetsImagesPetPotDef) {
          return model.selectDecorationMap[PET_POT]?.image?.replaceFirst('pet_pot', 'pet_pot_fore');
        }
        return null;
      },
    );
  }
}
