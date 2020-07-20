import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:launch_review/launch_review.dart';

Future showRatingDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_rating",
    context: context,
    builder: (context) => WillPopScope(
      child: _RatingDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _RatingDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.transparent,
        body: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
          child: Container(
              padding: EdgeInsets.symmetric(horizontal: 14),
              alignment: Alignment(0.0, 0.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                      constraints: BoxConstraints(maxWidth: 332 * 1.1, maxHeight: 460 * 1.1),
                      child: AspectRatio(
                        aspectRatio: 332 / 460,
                        child: Stack(
                          fit: StackFit.loose,
                          children: [
                            Align(alignment: Alignment.center, child: Image.asset(R.assetsImagesRatingDialogBg)),
                            Align(
                              alignment: Alignment(0.0, 0.7),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(S.of(context).invitationLetter,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                          fontSize: 23,
                                          color: Colors.black,
                                          fontWeight: getFontWeight(context),
                                          fontFamily: getFamilyName(context))),
                                  SizedBox(height: 9),
                                  Text(
                                    S.of(context).rating_dialog_text,
                                    textAlign: TextAlign.center,
                                    style: TextStyle(fontSize: 14, color: Colors.black, fontWeight: FontWeight.w400),
                                  ),
                                  SizedBox(height: 34),
                                  ClickScaleWidget(
                                    onTap: () async {
                                      umengEvent(name: "rating_go_now");
                                      MusicPlayUtil.playButtonMusic(context);
                                      if (!await AdjustHelper.onlyOnceSp(AdjustHelper.rating_statistical)) {
                                        AdjustHelper.adjustTrackEvent(AdjustHelper.rating_statistical);
                                        AdjustHelper.setOnlyOnceSp(AdjustHelper.rating_statistical);
                                      }
                                      LaunchReview.launch(androidAppId: "com.game.brain.draw", iOSAppId: "1519040487");
                                    },
                                    width: 200,
                                    height: 77,
                                    scale: 0.9,
                                    child: Container(
                                      decoration: BoxDecoration(
                                          image: DecorationImage(image: AssetImage(R.assetsImagesRatingDialogGoNow))),
                                      alignment: Alignment.center,
                                      child: StrokeTextWidget(
                                        text: S.of(context).ratingGoNow,
                                        fontSize: 24,
                                        fontWeight: getFontWeight(context),
                                        fontFamily: getFamilyName(context),
                                      ),
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                      )),
                  SizedBox(height: 18),
                  ClickScaleWidget(
                      onTap: () {
                        umengEvent(name: "rating_close");
                        MusicPlayUtil.playButtonMusic(context);
                        Navigator.of(context).pop();
                      },
                      width: 44,
                      height: 44,
                      scale: 0.9,
                      child: Image.asset(R.assetsImagesSettingClose, width: 44, height: 44))
                ],
              )),
        ));
  }
}
