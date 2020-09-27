import 'dart:ui';

import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/provider/show_interstitial_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

Future showGameSettingDialog(BuildContext context, {String isBackHome, int level, VoidCallback exitGameCall}) {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_game_setting",
    context: context,
    builder: (context) => WillPopScope(
      child: _GameSettingDialog(
        exitGameCall: exitGameCall,
        isBackHome: isBackHome,
        level: level,
      ),
      onWillPop: () async => false,
    ),
  );
}

class _GameSettingDialog extends StatefulWidget {
  final VoidCallback exitGameCall;

  final String isBackHome;

  final int level;

  const _GameSettingDialog({this.exitGameCall, this.isBackHome, this.level});

  @override
  __GameSettingDialogState createState() => __GameSettingDialogState();
}

class __GameSettingDialogState extends State<_GameSettingDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 7, sigmaY: 7),
          child: Center(
            child: Container(
              margin: EdgeInsets.only(left: 30, right: 23),
              constraints: BoxConstraints(maxWidth: 307 * 1.1, maxHeight: 292 * 1.1),
              child: AspectRatio(
                aspectRatio: 307 / 292,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Positioned.fill(child: Image.asset(R.assetsImagesGameSettingBg)),
                    Column(
                      children: [
                        Expanded(
                          flex: 5,
                          child: Selector<RemoteConfigModel, bool>(
                            selector: (context, model) => model.showCartoon2 == 2 || model.showCartoon2 == 3,
                            builder: (context, showCartoon, child) => Center(
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _SettingMusic(),
                                  SizedBox(width: 30),
                                  _SettingVibration(),
                                  if (showCartoon) SizedBox(width: 30),
                                  if (showCartoon) _SettingCartoon(),
                                ],
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 3,
                          child: Center(child: _ContinuePlay()),
                        ),
                        Expanded(
                          flex: 3,
                          child: Center(
                              child: _ExitGame(
                                  exitGameCall: widget.exitGameCall,
                                  isBackHome: widget.isBackHome,
                                  level: widget.level)),
                        ),
                        SizedBox(height: 16),
                      ],
                    )
                  ],
                ),
              ),
            ),
          )),
    );
  }
}

class _ExitGame extends StatelessWidget {
  final VoidCallback exitGameCall;

  final String isBackHome;

  final int level;

  const _ExitGame({this.exitGameCall, this.isBackHome, this.level});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await Provider.of<ShowInterstitialModel>(context, listen: false).showInterstitial(context, level: level);

        Navigator.of(context).pop();
        exitGameCall();
        if (isBackHome == "true") {
          PageConfig.instance.startHomePage(context);
        } else {
          Navigator.of(context).pop();
        }
      },
      child: Container(
        width: 250,
        height: 55,
        alignment: Alignment(0.0, -0.2),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoryEndSelectBg))),
        child: StrokeTextWidget(
          text: S.of(context).backHome,
          fontSize: 22,
          fontFamily: getFamilyName(context),
          fontWeight: getFontWeight(context),
        ),
      ),
    );
  }
}

class _ContinuePlay extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        MusicPlayUtil.playButtonMusic(context);
        Navigator.of(context).pop();
      },
      child: Container(
        width: 250,
        height: 55,
        alignment: Alignment(0.0, -0.2),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoryEndSelectGreenBg))),
        child: StrokeTextWidget(
          text: S.of(context).continueToPlay,
          fontSize: 22,
          fontFamily: getFamilyName(context),
          fontWeight: getFontWeight(context),
        ),
      ),
    );
  }
}

class _SettingMusic extends StatefulWidget {
  @override
  __SettingMusicState createState() => __SettingMusicState();
}

class __SettingMusicState extends State<_SettingMusic> {
  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, bool>(
        selector: (context, model) => model.isPlayMusic,
        builder: (_, isPlay, child) => GestureDetector(
              onTap: () {
                umengEvent(name: "setting_play_music", label: "${!isPlay}");
                Provider.of<GlobalModel>(context, listen: false).isPlayMusic = !isPlay;
                if (!isPlay) {
                  MusicPlayUtil.playButtonMusic2(context);
                  MusicPlayUtil.onResumeBackgroundMusic(context);
                } else {
                  MusicPlayUtil.audioPlayer?.pause();
                }
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    isPlay ? R.assetsImagesGameSettingMusicOn : R.assetsImagesGameSettingMusicOff,
                    width: 55,
                    height: 55,
                  ),
                  SizedBox(height: 9),
                  Text(
                    S.of(context).setting_music,
                    style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ));
  }
}

class _SettingVibration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, bool>(
        selector: (context, model) => model.isVibration,
        builder: (context, isPlay, child) => GestureDetector(
              onTap: () {
                umengEvent(name: "setting_vibration", label: "${!isPlay}");
                if (!isPlay) {
                  MusicPlayUtil.onceVibration2(context);
                }
                Provider.of<GlobalModel>(context, listen: false).isVibration = !isPlay;
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    isPlay ? R.assetsImagesGameSettingVibrationOn : R.assetsImagesGameSettingVibrationOff,
                    width: 55,
                    height: 55,
                  ),
                  SizedBox(height: 9),
                  Text(
                    S.of(context).setting_vibration,
                    style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ));
  }
}

class _SettingCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, bool>(
        selector: (context, model) => model.isShowCartoon,
        builder: (context, isPlay, child) => GestureDetector(
              onTap: () {
                umengEvent(name: "setting_showCartoon", label: "${!isPlay}");
                MusicPlayUtil.playButtonMusic(context);
                Provider.of<GlobalModel>(context, listen: false).isShowCartoon = !isPlay;
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    isPlay ? R.assetsImagesGameSettingCartoonOn : R.assetsImagesGameSettingCartoonOff,
                    width: 55,
                    height: 55,
                  ),
                  SizedBox(height: 9),
                  Text(
                    S.of(context).cartoon,
                    style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ));
  }
}
