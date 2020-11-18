import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controller.dart';
import 'package:flutter/material.dart';

class PetAnimWidget extends StatelessWidget {
  final FlareController controller;

  PetAnimWidget({this.controller});

  @override
  Widget build(BuildContext context) {
    return FlareActor(
      'assets/animations/pet_duck.flr',
      animation: '呼吸',
      fit: BoxFit.fitWidth,
      alignment: Alignment.bottomCenter,
      shouldClip: false,
      controller: controller,
    );
  }
}
