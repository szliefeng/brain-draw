import 'dart:ui';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

Future showShareDialog(BuildContext context, {GameProfileBean gameProfileBean, String umentTag}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_share",
    context: context,
    builder: (context) => WillPopScope(
      child: _ShareDialog(
        gameProfileBean,
        umentTag: umentTag,
      ),
      onWillPop: () async => false,
    ),
  );
}

class _ShareDialog extends StatelessWidget {
  final GameProfileBean gameProfileBean;

  final String umentTag;

  _ShareDialog(this.gameProfileBean, {this.umentTag});

  final GlobalKey _paintKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Align(
        alignment: Alignment.topCenter,
        child: Container(
            constraints: BoxConstraints(maxHeight: safetyHeight),
            padding: EdgeInsets.symmetric(vertical: 20.w),
            alignment: Alignment.center,
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Center(
                    child: SizedBox(
                      width: 302.w,
                      child: AspectRatio(
                        aspectRatio: 302 / 444,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            RepaintBoundary(
                              key: _paintKey,
                              child: Stack(
                                fit: StackFit.expand,
                                children: <Widget>[
                                  Positioned.fill(child: Image.asset(R.assetsImagesShareImageBg, fit: BoxFit.contain,)),
                                  Column(children: <Widget>[
                                    Expanded(
                                      flex: 1,
                                      child: Stack(
                                        fit: StackFit.expand,
                                        children: <Widget>[
                                          if (gameProfileBean != null)
                                            Padding(
                                                padding: EdgeInsets.all(10.w), child: MaterialView(gameProfileBean, false)),
                                          Align(
                                            alignment: Alignment(-0.78, -0.9),
                                            child: Column(
                                              mainAxisSize: MainAxisSize.min,
                                              children: <Widget>[
                                                Image.asset(
                                                  R.assetsImagesShareAppIcon,
                                                  width: 43.w,
                                                  height: 43.w,
                                                ),
                                                SizedBox(
                                                  height: 2.w,
                                                ),
                                                Text(
                                                  "brain draw",
                                                  style: TextStyle(
                                                      fontSize: 9.sp,
                                                      color: Colors.black,
                                                      fontFamily: "yuan",
                                                      fontWeight: FontWeight.bold),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 81.w,
                                      padding: EdgeInsets.symmetric(horizontal: 42.w),
                                      child: Text(
                                        S.of(context).iHavePassedTheLevelSeeWhoIsSmarter,
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          fontSize: 18.sp,
                                          color: Colors.black,
                                          fontWeight: getFontWeight(context),
                                          fontFamily: getFamilyName(context),
                                        ),
                                      ),
                                    )
                                  ]),
                                ],
                              ),
                            ),
                            Align(
                              alignment: Alignment(0.84, -0.92),
                              child: InkWell(
                                  splashColor: Colors.transparent,
                                  highlightColor: Colors.transparent,
                                  onTap: () {
                                    FeedbackUtil.click();
                                    Navigator.of(context).pop();
                                  },
                                  child: Image.asset(R.assetsImagesGameBack, width: 27.w, height: 27.w)),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 15.w,
                ),
                ClickScaleWidget(
                  width: 200.w,
                  height: 77.w,
                  onTap: () async {
                    FeedbackUtil.click();
                    umengEvent(name: "share_image", label: umentTag);
                    await ImageUtils.shareImage(context, _paintKey);
                    Navigator.of(context).pop();
                  },
                  child: Container(
                    alignment: Alignment.center,
                    decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesShareShareBg))),
                    child: StrokeTextWidget(
                      text: S.of(context).share,
                      fontSize: 24.sp,
                      fontWeight: getFontWeight(context),
                      fontFamily: getFamilyName(context),
                    ),
                  ),
                )
              ],
            )),
      ),
    );
  }
}
