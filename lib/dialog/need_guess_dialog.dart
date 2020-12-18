import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/size_extension.dart';

import '../r.dart';

Future showNeedGuessDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_need_guess",
    context: context,
    builder: (context) => WillPopScope(
      child: _NeedGuessDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _NeedGuessDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 306.w,
              height: 306.w,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(R.assetsImagesNeedGuessDialogBg)),
                  Positioned(
                    right: 5.w,
                    top: 7.w,
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        umengEvent(name: 'click_need_guess_close');
                        Navigator.of(context).pop();
                        LevelShowDialogHelper.showDefaultRewardDialog(context);
                      },
                      child: Padding(
                        padding: EdgeInsets.all(13.w),
                        child: Image.asset(R.assetsImagesIcClose, width: 17.w, height: 17.w),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 50.w,
                    right: 50.w,
                    bottom: 29.w,
                    child: Text(
                      S.of(context).nowYouNeedToGuessWhatToDraw,
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.sp, color: Colors.black),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 15.w),
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: () async {
                umengEvent(name: 'click_need_guess_ok');
                Navigator.of(context).pop();
                LevelShowDialogHelper.showDefaultRewardDialog(context);
              },
              child: Container(
                width: 236.w,
                height: 62.w,
                alignment: Alignment.center,
                decoration:
                    BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesIcBtnYellow226))),
                child: StrokeTextWidget(
                  text: S.of(context).OK,
                  fontSize: 22.sp,
                  fontWeight: FontWeight.w900,
                  fontFamily: '',
                  strokeWidth: 3.w,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
