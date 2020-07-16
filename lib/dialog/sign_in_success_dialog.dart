import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';

Future showSignInSuccessDialog(BuildContext context, {int award = 2}) {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_sign_in_success",
    context: context,
    builder: (context) => WillPopScope(
      child: _SignInSuccessDialog(award),
      onWillPop: () async => false,
    ),
  );
}

class _SignInSuccessDialog extends StatefulWidget {
  final int award;

  _SignInSuccessDialog(this.award);

  @override
  _SignInSuccessDialogState createState() => _SignInSuccessDialogState();
}

class _SignInSuccessDialogState extends State<_SignInSuccessDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
        child: Container(
          alignment: Alignment(0.0, -0.1),
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: 302 * 1.1, maxHeight: 222 * 1.1),
                child: AspectRatio(
                  aspectRatio: 302 / 222,
                  child: Stack(
                    children: <Widget>[
                      Positioned.fill(
                          child: Image.asset(
                        R.assetsImagesSignInSuccessBg,
                        fit: BoxFit.contain,
                      )),
                      Align(
                        alignment: Alignment.topCenter,
                        child: Container(
                          height: 36,
                          alignment: Alignment.center,
                          child: Text(
                            "success",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.black,
                              fontFamily: getFamilyName(context),
                              fontWeight: getFontWeight(context),
                            ),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment(0.0, 0.2),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Image.asset(
                              R.assetsImagesStoreLightBulb,
                              width: 88,
                              height: 88,
                              fit: BoxFit.contain,
                            ),
                            StrokeTextWidget(
                              text: "+${widget.award}",
                              fontWeight: FontWeight.w500,
                              fontSize: 34,
                              strokeWidth: 0,
                              secondColor: Colors.black,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 23),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Container(
                    width: 140,
                    height: 56,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage(R.assetsImagesSignInSuccessGoPlay),
                    )),
                    child: StrokeTextWidget(
                      text: "Go Play",
                      fontWeight: getFontWeight(context),
                      fontFamily: getFamilyName(context),
                      strokeWidth: 4,
                      fontSize: 22,
                    ),
                  ),
                  SizedBox(width: 7),
                  GestureDetector(
                    onTap: () {
                      MusicPlayUtil.playButtonMusic(context);
                      Navigator.of(context).pop();
                    },
                    child: Container(
                      width: 140,
                      height: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                        image: AssetImage(R.assetsImagesSignInSuccessReturn),
                      )),
                      child: StrokeTextWidget(
                        text: "Return",
                        fontWeight: getFontWeight(context),
                        fontFamily: getFamilyName(context),
                        strokeWidth: 4,
                        fontSize: 22,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
