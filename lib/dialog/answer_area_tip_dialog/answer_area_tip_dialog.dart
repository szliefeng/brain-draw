import 'dart:ui';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/dialog/base_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

import '../show_scale_rebound_dialog.dart';

Future showAnswerAreaTipDialog(BuildContext context) async {
  return showScaleReboundDialog(
    context: context,
    routeName: 'dialog_answer_area_tip',
    builder: (_) => _AnswerAreaTipDialog(),
    alignment: Alignment(-0.7,-0.75),
  );
}

class _AnswerAreaTipDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BaseDialog(
      child: Container(
        padding: EdgeInsets.only(top: 70.w, bottom: 30.w, left: 30.w, right: 30.w),
        constraints: BoxConstraints(maxHeight: safetyHeight),
        alignment: Alignment.topCenter,
        child: Column(
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 299 / 418,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned.fill(child: Image.asset(R.assetsImagesAnswerAreaTipDialogBg)),
                    _Content(),
                  ],
                ),
              ),
            ),
            SizedBox(height: 10.w),
            _Ok(),
            SizedBox(height: 40.w),
          ],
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
        SizedBox(height: 10.w),
        Expanded(
            flex: 2,child: Image.asset(R.assetsImagesImgAreaLimit)),
        Container(
          margin: EdgeInsets.only(top: 15.w, left: 10.w, right: 10.w),
          child: Text(
            S.of(context).area_limit,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),
        ),
        SizedBox(height: 20.w),
        Expanded(
            flex: 2,
            child: Image.asset(R.assetsImagesImgAreaNotLimit)),
        Container(
          margin: EdgeInsets.only(top: 15.w, left: 10.w, right: 10.w),
          child: Text(
            S.of(context).area_not_limit,
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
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
          width: 200.w,
          height: 77.w,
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

