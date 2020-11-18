import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'home_pet_change_anim.dart';

class PetImageBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<PetModel, bool>(
      builder: (_, isComplete, child) {
        if (isComplete == null) return SizedBox.shrink();

        if (isComplete) {
          return Align(
            alignment: Alignment(-0.6, -0.85),
            child: _ImageBubble(),
          );
        } else {
          return Align(
            alignment: Alignment(-0.6, -0.2),
            child: _ImageBubble(),
          );
        }
      },
      selector: (_, model) => model.isComplete,
    );
  }
}

class _ImageBubble extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetScaleAnim(
      tween: Tween<double>(begin: 1, end: 0),
      alignment: Alignment(0.5, 1),
      child: Image.asset(
        R.assetsImagesIcPetBubble,
        width: 73.tws_1_5,
      ),
    );
  }
}
