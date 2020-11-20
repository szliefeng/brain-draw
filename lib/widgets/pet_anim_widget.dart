import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controller.dart';
import 'package:flutter/material.dart';

import 'pet_anim_controller.dart';

class PetAnimWidget extends StatelessWidget {
  final FlareController controller;

  PetAnimWidget({this.controller});

  @override
  Widget build(BuildContext context) {
    debugPrint("controole --> ${controller.hashCode}");
    return Transform.scale(
      scale: 1.22,
      alignment: Alignment(0, 0.5),
      child: FlareActor(
        'assets/animations/pet_duck.flr',
        animation: ANIM_IDLE,
        fit: BoxFit.fitWidth,
        alignment: Alignment.bottomCenter,
        shouldClip: false,
        controller: controller,
      ),
    );
  }
}
