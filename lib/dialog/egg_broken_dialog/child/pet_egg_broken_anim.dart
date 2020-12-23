import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';

class PetEggBrokenAnim extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 360.tws_1_5,
      height: 360.tws_1_5,
      alignment: Alignment.bottomCenter,
      child: FlareActor(
        'assets/animations/egg_broken.flr',
        animation: '1',
        fit: BoxFit.fitWidth,
        alignment: Alignment.bottomCenter,
        shouldClip: false,
        antialias: false,
        callback: (name) async{
          if (name == '1') {
            var spUtil = await SpUtil.instance;
            spUtil.putBool(SharedPreferencesKeys.showPetBroken, true);
            Navigator.of(context).pop();
          }
        },
      ),
    );
  }
}
