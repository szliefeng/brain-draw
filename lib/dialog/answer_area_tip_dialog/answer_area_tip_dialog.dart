import 'dart:ui';

import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';

Future showAnswerAreaTipDialog(BuildContext context) async {
  return showScaleReboundDialog(
    context: context,
    routeName: 'dialog_answer_area_tip',
    builder: (_) => _AnswerAreaTipDialog(),
    alignment: Alignment(-0.4,-0.7)
  );
}

class _AnswerAreaTipDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          alignment: Alignment.topCenter,
          padding: EdgeInsets.only(top: 94),
          child: Container(
            margin: EdgeInsets.only(left: 30,right: 25),
            constraints: BoxConstraints(maxWidth: 306 * 1.1, maxHeight: 446 * 1.1),
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesAnswerAreaTipDialogBg))),
            child: AspectRatio(
              aspectRatio: 306 / 446,
              child: Stack(
                children: <Widget>[
                  Align(
                      alignment: Alignment.center,
                      child: _Content()),
                  Align(
                    alignment: Alignment(1.0,-0.94),
                    child: _Close(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Expanded(flex: 1,child: SizedBox()),
        Expanded(
            flex: 2,child: Image.asset(R.assetsImagesImgAreaLimit)),
        Container(
          margin: EdgeInsets.only(top: 15),
          child: Text(
            S.of(context).area_limit,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 58),
        Expanded(
            flex: 2,
            child: Image.asset(R.assetsImagesImgAreaNotLimit)),
        Container(
          margin: EdgeInsets.only(top: 15),
          child: Text(
            S.of(context).area_not_limit,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        Expanded(flex: 1,child: SizedBox()),
      ],
    );
  }
}

class _Close extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ()=> Navigator.pop(context),
      child: Padding(
        padding: EdgeInsets.all(20),
        child: Image.asset(
          R.assetsImagesIcClose,
          width: 17,
        ),
      ),
    );
  }
}
