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
import 'package:bestBrain/utils/tablet_size_extension.dart';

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
      body: Container(
          alignment: Alignment(0.0, -0.2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                width: 302.tws_1_5,
                height: 433.tws_1_5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    RepaintBoundary(
                      key: _paintKey,
                      child: Stack(
                        fit: StackFit.expand,
                        children: <Widget>[
                          Positioned.fill(child: Image.asset(R.assetsImagesShareImageBg, fit: BoxFit.contain)),
                          Column(children: <Widget>[
                            Expanded(
                              flex: 1,
                              child: Stack(
                                fit: StackFit.expand,
                                children: <Widget>[
                                  if (gameProfileBean != null)
                                    Padding(padding: EdgeInsets.all(10.tws_1_5), child: MaterialView(gameProfileBean, false)),
                                  Positioned(
                                    left: 14.tws_1_5,
                                    top: 12.tws_1_5,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      children: <Widget>[
                                        Image.asset(
                                          R.assetsImagesShareAppIcon,
                                          width: 43.tws_1_5,
                                          height: 43.tws_1_5,
                                        ),
                                        SizedBox(
                                          height: 2.tws_1_5,
                                        ),
                                        Text(
                                          "brain draw",
                                          style: TextStyle(
                                              fontSize: 9.sp_1_5,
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
                              height: 81.tws_1_5,
                              padding: EdgeInsets.symmetric(horizontal: 42.tws_1_5),
                              child: Text(
                                S.of(context).iHavePassedTheLevelSeeWhoIsSmarter,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 18.sp_1_5,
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
                    Positioned(
                      right: 14.tws_1_5,
                      top: 15.tws_1_5,
                      child: InkWell(
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () {
                            FeedbackUtil.click();
                            Navigator.of(context).pop();
                          },
                          child: Image.asset(R.assetsImagesGameBack, width: 27.tws_1_5, height: 27.tws_1_5)),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 15.tws_1_5,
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
    );
  }
}
