import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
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
                        child: _ModeItem(S.of(context).letThemTogether, "Two_balls", R.assetsImagesModeSelectTwoBalls),
                      ),
                      Expanded(
                        flex: 1,
                        child: _ModeItem(S.of(context).drawTheSuspect, "suspect", R.assetsImagesModeSelectSuspect),
                      ),
                      Expanded(
                        flex: 1,
                        child: _ModeItem(S.of(context).helpPeopleTattoo, "tattoo", R.assetsImagesModeSelectTattoo),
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

class _ModeItem extends StatelessWidget {
  final String text;

  final String umentTag;

  final String bg;

  _ModeItem(this.text, this.umentTag, this.bg);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        MusicPlayUtil.playButtonMusic(context);
        umengEvent(name: "mode_select_statistical", label: umentTag);
        showToast("感谢您的选择，我们已收到了您的建议");
        Navigator.of(context).pop();
      },
      child: Container(
        margin: EdgeInsets.only(left: 27, right: 21, top: 8),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(bg))),
        alignment: Alignment.topCenter,
        child: Container(
          height: 30,
          alignment: Alignment.center,
          child: StrokeTextWidget(
            text: text,
            fontSize: 18,
            strokeWidth: 3,
            fontWeight: getFontWeight(context),
            fontFamily: getFamilyName(context),
          ),
        ),
      ),
    );
  }
}
