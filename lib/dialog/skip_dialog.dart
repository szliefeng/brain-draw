import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';

Future showSkipDialog(BuildContext context, {VoidCallback skipClick}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_skip",
    alignment: Alignment(0.0, 0.7),
    context: context,
    builder: (context) => WillPopScope(
      child: _SkipDialog(skipClick: skipClick),
      onWillPop: () async => false,
    ),
  );
}

class _SkipDialog extends StatelessWidget {
  final VoidCallback skipClick;

  _SkipDialog({this.skipClick});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                constraints: BoxConstraints(
                  maxWidth: 303,
                  maxHeight: 271,
                ),
                margin: EdgeInsets.only(
                  bottom: 10.0 + (Device.get().isTablet ? 100 : 50) + 120 + 30,
                ),
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesSkipDialogBg))),
                child: AspectRatio(
                  aspectRatio: 303 / 271,
                  child: Stack(
                    children: <Widget>[
                      Positioned(
                        top: 10,
                        right: 3,
                        child: InkWell(
                          onTap: () {
                            umengEvent(name: "click_skip_dialog_close");
                            MusicPlayUtil.playButtonMusic(context);
                            Navigator.of(context).pop();
                          },
                          child: Padding(
                              padding: EdgeInsets.all(10),
                              child: Image.asset(R.assetsImagesSkipDialogClose, width: 20, height: 20)),
                        ),
                      ),
                      Positioned.fill(
                        child: Column(
                          children: <Widget>[
                            SizedBox(height: 20),
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                Image.asset(R.assetsImagesStoreLightBulb, width: 71, height: 71),
                                Text(
                                  "X2",
                                  style: TextStyle(fontSize: 56, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context), color: Colors.black),
                                )
                              ],
                            ),
                            SizedBox(height: 5),
                            Text(
                              S.of(context).Takes1PropsToSkipLevel(2),
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 18,
                                color: Colors.black,
                                fontWeight: getFontWeight(context), fontFamily: getFamilyName(context),
                              ),
                            ),
                            SizedBox(height: 10),
                            ClickScaleWidget(
                              onTap: () async {
                                umengEvent(name: "click_skip_dialog_skip");
                                MusicPlayUtil.playButtonMusic(context);
                                skipClick();
                                Navigator.of(context).pop();
                              },
                              width: 163,
                              height: 53,
                              scale: 0.9,
                              child: Container(
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage(R.assetsImagesSkipDialogSkipBg))),
                                alignment: Alignment.center,
                                child: StrokeTextWidget(
                                  text: S.of(context).skip,
                                  fontSize: 22,
                                  strokeWidth: 2,
                                  fontWeight: getFontWeight(context), fontFamily: getFamilyName(context),
                                ),
                              ),
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ));
  }
}
