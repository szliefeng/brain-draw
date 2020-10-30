import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';

class PetEggBrokenAnim extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: convertTableWidth(context, 360),
      height: convertTableWidth(context, 360),
      alignment: Alignment.bottomCenter,
      child: FlareActor(
        'assets/animations/egg_broken.flr',
        animation: '1',
        fit: BoxFit.fitWidth,
        alignment: Alignment.bottomCenter,
        shouldClip: false,
      ),
    );
  }
}
