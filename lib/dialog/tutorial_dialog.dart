import 'dart:ui';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future showTutorialDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showAnimDialog(
    routeName: "dialog_tutorial",
    animType: DialogAnimType.inFromBottom,
    context: context,
    barrierColor: Color(0xe6ffffff),
    builder: (context) => WillPopScope(
      child: _TutorialDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _TutorialDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Colors.transparent,
      body: Column(
        children: <Widget>[
          Expanded(
              flex: 1,
              child: FlareActor(
                "assets/animations/Painting_path.flr",
                fit: BoxFit.contain,
                alignment: Alignment.center,
                animation: "Painting path",
                antialias: true,
              )),
          SizedBox(height: 30.w),
          Padding(
              padding: EdgeInsets.symmetric(horizontal: 32.w),
              child: RichText(
                textAlign: TextAlign.center,
                text: TextSpan(children: [
                  TextSpan(
                    text: S.of(context).drawIt,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 27.sp,
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context)),
                  ),
                  TextSpan(
                    text: S.of(context).deficiency,
                    style: TextStyle(
                        color: Colors.red,
                        fontSize: 27.sp,
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context)),
                  ),
                  TextSpan(
                    text: S.of(context).canPassABarrier,
                    style: TextStyle(
                        color: Colors.black,
                        fontSize: 27.sp,
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context)),
                  ),
                ]),
              )),
          SizedBox(height: 18.w),
          ClickScaleWidget(
              onTap: () async {
                umengEvent(name: "click_tutorial_close");
                FeedbackUtil.click();
                var spUtil = await SpUtil.instance;
                spUtil.putBool(SharedPreferencesKeys.showDrawTutorial, false);
                Navigator.of(context).pop();
              },
              scale: 0.9,
              width: 220.w,
              height: 85.w,
              child: Container(
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesAnswerAreaTipDialogOk))),
                alignment: Alignment.center,
                child: StrokeTextWidget(
                  text: S.of(context).iCan,
                  fontSize: 24.sp,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context),
                ),
              )),
          SizedBox(height: bottomAdHeight + 20.w)
        ],
      ),
    );
  }
}
