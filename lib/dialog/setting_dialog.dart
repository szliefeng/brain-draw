import 'dart:ui';

import 'package:bestBrain/dialog/setting_dialog/setting_language_list_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_main_widget.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showSettingDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_setting",
    context: context,
    builder: (context) => WillPopScope(
      child: _SettingDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _SettingDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: ChangeNotifierProvider(
        create: (context) => SettingDialogModel(),
        builder: (context, child) => BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
            child: Consumer<SettingDialogModel>(
              builder: (context, model, child) => AnimatedSwitcher(
                duration: Duration(milliseconds: 250),
                child: model.isShowLanguage ? SettingLanguageListWidget() : SettingMainWidget(),
                transitionBuilder: (child, transitions) {
                  return MySlideTransition(
                    child: child,
                    direction: model.isShowLanguage? AxisDirection.left :AxisDirection.right,
                    position: transitions,
                  );
                },
              ),
            )),
      ),
    );
  }
}
