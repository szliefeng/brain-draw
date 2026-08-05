import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/sound/sound_player.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

// ignore: must_be_immutable
class DoubleBackToCloseApp extends StatelessWidget {
  final Widget? child;

  DoubleBackToCloseApp({this.child});

  DateTime? _lassPressedAt;

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      child: child!,
      onWillPop: () async {
        if (_lassPressedAt == null || (DateTime.now().difference(_lassPressedAt!) > Duration(seconds: 2))) {
          _lassPressedAt = DateTime.now();

          showToast(S.of(context).double_pop_tip);

          return false;
        }

        SoundPlayer.instance.dispose();

        return true;
      },
    );
  }
}
