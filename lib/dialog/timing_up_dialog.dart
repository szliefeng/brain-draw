import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';

Future showTimingUpDialog(BuildContext context, {VoidCallback againClick}) {
  return showScaleReboundDialog(
    routeName: "dialog_timing_up",
    context: context,
    builder: (context) => WillPopScope(
      child: _TimingUpDialog(againClick),
      onWillPop: () async => false,
    ),
  );
}

class _TimingUpDialog extends StatelessWidget {
  final VoidCallback againClick;

  const _TimingUpDialog(this.againClick);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 0.5, sigmaY: 0.5),
          child: Container(
            alignment: Alignment(0.0, 0.7),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Container(
                  alignment: Alignment(0.0,0.6),
                  constraints: BoxConstraints(minWidth: 295, minHeight: 191, maxWidth: 295 * 1.1, maxHeight: 191 * 1.1),
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesTimeUpBg))),
                  child: StrokeTextWidget(
                    text: S.of(context).timeUp,
                    fontSize: 26,
                    fontFamily: "",
                    fontWeight:FontWeight.w900,
                  ),
                ),
                SizedBox(height: 38),
                InkWell(
                  onTap: () {
                    if (againClick != null) {
                      againClick();
                    }
                    Navigator.of(context).pop();
                  },
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: 158, minHeight: 74, maxWidth: 158 * 1.1, maxHeight: 74 * 1.1),
                    child: Image.asset(R.assetsImagesAgainPlayBg),
                  ),
                )
              ],
            ),
          )),
    );
  }
}
