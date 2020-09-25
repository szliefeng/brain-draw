import 'dart:ui';

import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:flutter/material.dart';

import 'pass_all_ok.dart';
import 'pass_all_top_card.dart';

Future showPassAllDialog(BuildContext context) {
  return showScaleReboundDialog(
    context: context,
    routeName: 'dialog_pass_all',
    builder: (_) => _PassAllDialog(),
  );
}

class _PassAllDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
      child: BaseDialog(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              PassAllTopCard(),
              Container(height: 19),
              PassAllOk(),
            ],
          ),
        ),
      ),
    );
  }
}
