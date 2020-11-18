import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'pet_anim_controller.dart';

class Pet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return FlareActor(
      'assets/animations/pet_duck.flr',
      animation: '呼吸',
      // animation: '挥手',
      fit: BoxFit.fitWidth,
      alignment: Alignment.bottomCenter,
      shouldClip: false,
      controller: PetDuckAnimController(Provider.of<PetModel>(context, listen: false)),
    );
  }
}
