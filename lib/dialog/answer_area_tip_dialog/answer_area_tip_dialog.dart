import 'dart:ui';

import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

import '../show_anim_dialog.dart';

Future showAnswerAreaTipDialog(BuildContext context) async {
  return showAnimDialog(
    context: context,
    routeName: 'dialog_answer_area_tip',
    builder: (_) => _AnswerAreaTipDialog(),
    alignment: Alignment(-0.7,-0.75),
    animType: DialogAnimType.scale,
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
          padding: EdgeInsets.only(top: 70),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                margin: EdgeInsets.only(left: 28,right: 33),
                constraints: BoxConstraints(maxWidth: 299 * 1.1, maxHeight: 418 * 1.1),
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesAnswerAreaTipDialogBg))),
                child: AspectRatio(
                  aspectRatio: 299 / 418,
                  child: _Content(),
                ),
              ),
              SizedBox(height: 20),
              _Ok(),
            ],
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

class _Ok extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        onTap: () => Navigator.of(context).pop(),
        child: Container(
          width: 200,
          height: 77,
          alignment: Alignment(0.0, -0.1),
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesAnswerAreaTipDialogOk))),
          child: StrokeTextWidget(
            text: S.of(context).OK,
            fontSize: 28.sp,
            fontWeight: getFontWeight(context),
            fontFamily: getFamilyName(context),
          ),
        ));
  }
}

