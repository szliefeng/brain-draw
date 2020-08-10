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
            constraints: BoxConstraints(maxWidth: 309 * 1.1,maxHeight: 534 * 1.1),
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(R.assetsImagesModeSelectDialogBg)
              )
            ),
            child: Column(
              children: <Widget>[
                Container(
                  height: 42,
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    splashColor: Colors.transparent,
                    highlightColor: Colors.transparent,
                    onTap: () {
                      MusicPlayUtil.playButtonMusic(context);
                      umengEvent(name: "mode_select_statistical_close");
                      Navigator.of(context).pop();
                    },
                    child: Padding(
                        padding: EdgeInsets.only(right: 15,top: 15),
                        child: Image.asset(R.assetsImagesGameBack, width: 27, height: 27)),
                  ),
                ),
                Image.asset(R.assetsImagesModeSelectPic,width: 240,height: 194),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 42,vertical: 5),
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
                SizedBox(height: 15),
                Expanded(
                  flex: 1,
                  child:_ModeItem(S.of(context).multiplayerMode,"multiplayer"),
                ),
                Expanded(
                  flex: 1,
                  child: _ModeItem(S.of(context).storyMode,"story"),
                ),
                Expanded(
                  flex: 1,
                  child: _ModeItem(S.of(context).needBoth,"both"),
                ),
                SizedBox(
                  height: 38,
                )
              ],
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

  _ModeItem(this.text,this.umentTag);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: (){
        MusicPlayUtil.playButtonMusic(context);
        umengEvent(name: "mode_select_statistical",label: umentTag);
        showToast("感谢您的选择，我们已收到了您的建议");
        Navigator.of(context).pop();
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 24,vertical: 5),
        decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(R.assetsImagesModeSelectButtonBg)
            )
        ),
        alignment: Alignment.center,
        child: StrokeTextWidget(
          text: text,
          fontSize: 24,
          strokeWidth: 3,
          fontWeight: getFontWeight(context),
          fontFamily: getFamilyName(context),
        ),
      ),
    );
  }
}

