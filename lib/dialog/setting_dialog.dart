import 'dart:ui';

import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/email_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:launch_review/launch_review.dart';
import 'package:provider/provider.dart';

Future showSettingDialog(BuildContext context) async {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showAnimDialog(
    animType: DialogAnimType.scale,
    context: context,
    builder: (context) => WillPopScope(
      child: _SettingDialog(),
      onWillPop: () async => false,
    ),
  );
}

class _SettingDialog extends StatelessWidget {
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
                constraints: BoxConstraints(maxHeight: 386, maxWidth: 332),
                child: AspectRatio(
                  aspectRatio: 332 / 386,
                  child: Stack(
                    children: [
                      Positioned.fill(child: Image.asset(R.assetsImagesSettingBg, fit: BoxFit.contain)),
                      Align(
                        alignment: Alignment(0, -0.88),
                        child: Text(
                          S.of(context).setting_set_up,
                          textAlign: TextAlign.center,
                          style: TextStyle(fontSize: 24, color: Colors.black, fontFamily: "baloob"),
                        ),
                      ),
                      Align(
                        alignment: Alignment(0.0, 0.25),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 47),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  Image.asset(R.assetsImagesSettingMusic, width: 44, height: 44),
                                  SizedBox(width: 7),
                                  Text(
                                    S.of(context).setting_music,
                                    style: TextStyle(
                                        fontSize: 19.5, color: Colors.black, fontFamily: "baloob", decoration: null),
                                  ),
                                  Spacer(),
                                  Selector<GlobalModel, bool>(
                                      selector: (context, model) => model.isPlayMusic,
                                      builder: (context, isPlay, child) => GestureDetector(
                                            onTap: () {
                                              umengEvent(name: "setting_play_music", label: "${!isPlay}");
                                              if (!isPlay) {
                                                MusicPlayUtil.playButtonMusic2(context);
                                              }
                                              Provider.of<GlobalModel>(context, listen: false).isPlayMusic = !isPlay;
                                            },
                                            child: Image.asset(
                                              isPlay ? R.assetsImagesSettingMusiceOn : R.assetsImagesSettingMusicOff,
                                              width: 66,
                                              height: 34,
                                            ),
                                          ))
                                ],
                              ),
                              SizedBox(height: 27),
                              InkWell(
                                onTap: () {
                                  umengEvent(name: "setting_rating");
                                  MusicPlayUtil.playButtonMusic(context);
                                  LaunchReview.launch(androidAppId: "com.game.brain.draw", iOSAppId: "1519040487");
                                },
                                child: Row(
                                  children: [
                                    Image.asset(R.assetsImagesSettingRating, width: 44, height: 44),
                                    SizedBox(width: 7),
                                    Text(
                                      S.of(context).setting_rating,
                                      style: TextStyle(fontSize: 19.5, color: Colors.black, fontFamily: "baloob"),
                                    ),
                                    Spacer(),
                                    Image.asset(
                                      R.assetsImagesSettingRightArrow,
                                      width: 30,
                                      height: 30,
                                    )
                                  ],
                                ),
                              ),
                              SizedBox(height: 27),
                              InkWell(
                                onTap: () {
                                  umengEvent(name: "setting_feedback");
                                  MusicPlayUtil.playButtonMusic(context);
                                  sendEmail(context);
                                },
                                child: Row(
                                  children: [
                                    Image.asset(R.assetsImagesSettingFeedback, width: 44, height: 44),
                                    SizedBox(width: 7),
                                    Text(
                                      S.of(context).setting_feedback,
                                      style: TextStyle(fontSize: 19.5, color: Colors.black, fontFamily: "baloob"),
                                    ),
                                    Spacer(),
                                    Image.asset(
                                      R.assetsImagesSettingRightArrow,
                                      width: 30,
                                      height: 30,
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 18),
              ClickScaleWidget(
                  onTap: () {
                    umengEvent(name: "setting_close");
                    MusicPlayUtil.playButtonMusic(context);
                    Navigator.of(context).pop();
                  },
                  width: 44,
                  height: 44,
                  scale: 0.9,
                  child: Image.asset(R.assetsImagesSettingClose, width: 44, height: 44))
            ],
          ),
        ),
      ),
    );
  }
}
