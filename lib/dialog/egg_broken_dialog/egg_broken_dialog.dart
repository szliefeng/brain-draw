import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:flutter/material.dart';

import 'child/pet_egg_bottom.dart';
import 'child/pet_egg_broken_anim.dart';

Future showEggBrokenDialog(BuildContext context) {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_egg_broken',
    barrierColor: Colors.black.withOpacity(0.8),
    builder: (_) => _EggBrokenDialog(),
  );
}

class _EggBrokenDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
        child: BaseDialog(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                PetEggBrokenAnim(),
                PetEggBottom(),
              ],
            ),
          ),
        ),
        onWillPop: () async => false);
  }
}
