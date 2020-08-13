import 'dart:typed_data';
import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';

Future showShareDialog(BuildContext context,{GameProfileBean gameProfileBean,Uint8List image,String umentTag}) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return await showScaleReboundDialog(
    routeName: "dialog_share",
    context: context,
    builder: (context) => WillPopScope(
      child: _ShareDialog(gameProfileBean,image,umentTag: umentTag,),
      onWillPop: () async => false,
    ),
  );
}

class _ShareDialog extends StatelessWidget {
  final GameProfileBean gameProfileBean;

  final Uint8List image;

  final String umentTag;

  _ShareDialog(this.gameProfileBean,this.image,{this.umentTag});

  final GlobalKey _paintKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
        child: Center(
          child: Container(
            margin: EdgeInsets.symmetric(horizontal: 28),
              constraints: BoxConstraints(maxWidth: 302 * 1.1, maxHeight: 525 * 1.1),
              child: AspectRatio(
                aspectRatio: 302 / 525,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          RepaintBoundary(
                            key: _paintKey,
                            child: Stack(
                              fit: StackFit.expand,
                              children: <Widget>[
                                Positioned.fill(child: Image.asset(R.assetsImagesShareImageBg)),
                                Column(children: <Widget>[
                                  Expanded(
                                    flex: 1,
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: <Widget>[
                                        if (image != null) Padding(padding: EdgeInsets.all(10),child: Image.memory(image)),
                                        if (gameProfileBean != null) Padding(padding: EdgeInsets.all(10),child: MaterialView(gameProfileBean, false)),
                                        Align(
                                          alignment: Alignment(-0.85, -0.9),
                                          child: Column(
                                            mainAxisSize: MainAxisSize.min,
                                            children: <Widget>[
                                              Image.asset(
                                                R.assetsImagesShareAppIcon,
                                                width: 43,
                                                height: 43,
                                              ),
                                              SizedBox(
                                                height: 2,
                                              ),
                                              Text(
                                                "brain draw",
                                                style: TextStyle(
                                                    fontSize: 9,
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
                                    height: 81,
                                    padding: EdgeInsets.symmetric(horizontal: 42),
                                    child: Text(
                                      S.of(context).iHavePassedTheLevelSeeWhoIsSmarter,
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontSize: 18,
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
                            alignment: Alignment(0.85, -0.92),
                            child: InkWell(
                                splashColor: Colors.transparent,
                                highlightColor: Colors.transparent,
                                onTap: () {
                                  MusicPlayUtil.playButtonMusic(context);
                                  Navigator.of(context).pop();
                                },
                                child: Image.asset(R.assetsImagesGameBack, width: 27, height: 27)),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 15,
                    ),
                    ClickScaleWidget(
                      width: 200,
                      height: 77,
                      onTap: () async {
                        MusicPlayUtil.playButtonMusic(context);
                        umengEvent(name: "share_image",label: umentTag);
                        await ImageUtils.shareImage(context, _paintKey);
                        Navigator.of(context).pop();
                      },
                      child: Container(
                        alignment: Alignment.center,
                        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesShareShareBg))),
                        child: StrokeTextWidget(
                          text: S.of(context).share,
                          fontSize: 24,
                          fontWeight: getFontWeight(context),
                          fontFamily: getFamilyName(context),
                        ),
                      ),
                    )
                  ],
                ),
              )),
        ),
      ),
    );
  }
}
