import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

Future showLoadingDialog(BuildContext context, {bool bg = false}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showAnimDialog(
    routeName: "dialog_loading",
    animType: DialogAnimType.fadeIn,
    context: context,
    builder: (context) => WillPopScope(
      child: _LoadingDialog(bg),
      onWillPop: () async => false,
    ),
  );
}

class _LoadingDialog extends StatelessWidget {
  final bool bg;

  _LoadingDialog(this.bg);

  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: Center(
        child: dialogCenterWidget(context),
      ),
    );
  }

  Widget dialogCenterWidget(BuildContext context) {
    return Container(
      width: 120,
      height: 80,
      alignment: Alignment.center,
      decoration: bg
          ? BoxDecoration(
              color: Colors.black.withOpacity(0.6),
              borderRadius: BorderRadius.circular(8),
            )
          : null,
      child: _child(context),
    );
  }

  Widget _child(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        SpinKitFadingCircle(
          color: const Color(0xFFFF82AD),
          size: 30,
        ),
        SizedBox(height: 10),
        Text(
          S.of(context).loading,
          style: TextStyle(fontSize: 12, color: Colors.white, fontWeight: FontWeight.bold),
        )
      ],
    );
  }
}
