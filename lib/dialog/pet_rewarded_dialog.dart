import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showPetRewardedDialog(BuildContext context, {bool replace = false}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_upgrade_no_coin",
    context: context,
    builder: (context) => WillPopScope(
      child: _PetRewardedLevelDialog(replace),
      onWillPop: () async => false,
    ),
  );
}

class _PetRewardedLevelDialog extends StatelessWidget {

  const _PetRewardedLevelDialog(this.replace);

  final bool replace;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(false);
                },
                child: Text("Close"),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.of(context).pop(true);
                  PageConfig.instance.startPetRewardedLevelPage(context, selectLevel: Provider.of<PetRewardedLevelModel>(context,listen: false).level, replace: replace);
                },
                child: Text("next"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
