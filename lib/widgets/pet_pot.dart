import 'package:bestBrain/model/bean/pet_decoration_style.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetPot extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, String>(
      builder: (_, image, child) => image == null ? SizedBox.shrink() : _Pot(image),
      selector: (_, model) {
        if (model.isComplete != true) return null;

        return model.selectDecorationMap[PET_POT]?.image;
      },
    );
  }
}

class _Pot extends StatelessWidget {
  final String image;

  _Pot(this.image);

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      image,
      width: 360.tws_1_5,
      height: 360.tws_1_5,
      fit: BoxFit.cover,
      alignment: Alignment.topCenter,
    );
  }
}
