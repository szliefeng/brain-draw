import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/clipper_shape_border.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

Future showSelectModeStatisticalDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_select_mode_statistical",
    context: context,
    builder: (context) => WillPopScope(
      child: _SelectModeDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _SelectModeDialog extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
        child: Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 22),
            constraints: BoxConstraints(maxWidth: 317 * 1.1, maxHeight: 607 * 1.1),
            child: AspectRatio(
              aspectRatio: 317 / 607,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(R.assetsImagesModeSelectDialogBg)),
                  Column(
                    children: <Widget>[
                      SizedBox(height: 42),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 42, vertical: 5),
                        child: Text(
                          S.of(context).whichOfTheFollowingFunctionsDoYouWant,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: 18,
                            fontFamily: getFamilyName(context),
                            fontWeight: getFontWeight(context),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: _ModeItem(S.of(context).letThemTogether, "Two_balls", R.assetsImagesModeSelectTwoBalls,Color(0xffFFB208)),
                      ),
                      Expanded(
                        flex: 1,
                        child: _ModeItem(S.of(context).drawTheSuspect, "suspect", R.assetsImagesModeSelectSuspect,Color(0xff8AD850)),
                      ),
                      Expanded(
                        flex: 1,
                        child: _ModeItem(S.of(context).helpPeopleTattoo, "tattoo", R.assetsImagesModeSelectTattoo,Color(0xff3B94FF)),
                      ),
                      SizedBox(
                        height: 19,
                      )
                    ],
                  ),
                  Align(
                    alignment: Alignment(0.85, -0.92),
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        MusicPlayUtil.playButtonMusic(context);
                        umengEvent(name: "mode_select_statistical_close");
                        Navigator.of(context).pop();
                      },
                      child: Image.asset(R.assetsImagesGameBack, width: 27, height: 27),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const String _clipPath =
    "M217.58,2.67c-2.63-.27-5.31-.42-7.93-.54C153.47-.59,117-.4,60.75,1,44.17,1.41,21-1.32,8.41,8.6,2.82,13,.85,19.23.23,25.23c-.67,6.42,0,13.05,3.45,19A28.82,28.82,0,0,0,22,57.24c4.58,1.09,9.46,1.19,14.27,1.27C95.53,59.6,135.67,60.45,195,59.73c13.13-.15,27.72-.85,36.79-7.84,10.57-8.14,12.15-24.54,8.39-34.91A19.79,19.79,0,0,0,231,6.22C227.1,4.12,222.42,3.17,217.58,2.67Z";

class _ModeItem extends StatelessWidget {
  final String text;

  final String umentTag;

  final String bg;

  final Color color;

  _ModeItem(this.text, this.umentTag, this.bg, this.color) : assert(color != null);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        MusicPlayUtil.playButtonMusic(context);
        umengEvent(name: "mode_select_statistical", label: umentTag);
        showToast(S.of(context).thanksAdvice);
        Navigator.of(context).pop();
      },
      child: Container(
        margin: EdgeInsets.only(left: 27, right: 21, top: 8),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(bg),
            Align(
              alignment: Alignment.topCenter,
              child: Material(
                color: color,
                shape: ClipperShapeBorder(_clipPath, Size(242, 60)),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                  child: StrokeTextWidget(
                    text: text,
                    fontSize: 14,
                    strokeWidth: 3,
                    fontWeight: getFontWeight(context),
                    fontFamily: getFamilyName(context),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
