import 'dart:ui';

import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

Future showGameSettingDialog(BuildContext context, {VoidCallback exitGameCall, int level, bool bgBlur = true}) {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_game_setting",
    context: context,
    builder: (context) => WillPopScope(
      child: _GameSettingDialog(
        exitGameCall: exitGameCall,
        bgBlur: bgBlur,
        level: level,
      ),
      onWillPop: () async => false,
    ),
  );
}

class _GameSettingDialog extends StatefulWidget {
  final VoidCallback exitGameCall;

  final bool bgBlur;

  final int level;

  const _GameSettingDialog({this.exitGameCall, this.level, this.bgBlur = true});

  @override
  __GameSettingDialogState createState() => __GameSettingDialogState();
}

class __GameSettingDialogState extends State<_GameSettingDialog> {
  @override
  Widget build(BuildContext context) {
    var child = _body();

    if (widget.bgBlur) {
      child = BackdropFilter(filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2), child: _body());
    }

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: child,
    );
  }

  Widget _body() {
    return Center(
      child: Container(
        margin: EdgeInsets.only(left: 30.w, right: 23.w),
        constraints: BoxConstraints(maxWidth: 307.w * 1.1, maxHeight: 292.w * 1.1),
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
                    child: Selector2<RemoteConfigModel, PetModel, bool>(
                      selector: (context, model, petModel) => (model.showCartoon2 == 2 || model.showCartoon2 == 3) && petModel.isComplete == true,
                      builder: (context, showCartoon, child) => Center(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            _SettingMusic(),
                            SizedBox(width: 30.w),
                            _SettingVibration(),
                            if (showCartoon) SizedBox(width: 30.w),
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
                      child: _ExitGame(exitGameCall: widget.exitGameCall),
                    ),
                  ),
                  SizedBox(height: 16.w),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}

class _ExitGame extends StatelessWidget {
  final VoidCallback exitGameCall;

  final int level;

  const _ExitGame({this.exitGameCall, this.level});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        await showInterstitial(context);

        Navigator.pop(context);
        exitGameCall?.call();
        Navigator.pop(context);
      },
      child: Container(
        width: 250.w,
        height: 55.w,
        alignment: Alignment(0.0, -0.2),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoryEndSelectBg))),
        child: StrokeTextWidget(
          text: S.of(context).backHome,
          fontSize: 22.sp,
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
        FeedbackUtil.click();
        Navigator.of(context).pop();
      },
      child: Container(
        width: 250.w,
        height: 55.w,
        alignment: Alignment(0.0, -0.2),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesStoryEndSelectGreenBg))),
        child: StrokeTextWidget(
          text: S.of(context).continueToPlay,
          fontSize: 22.sp,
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
    return Selector<SettingsToolModel, bool>(
      selector: (context, model) => model.music,
      builder: (_, isPlay, child) => GestureDetector(
        onTap: () => Provider.of<SettingsToolModel>(context, listen: false).logic.onMusic(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              isPlay ? R.assetsImagesGameSettingMusicOn : R.assetsImagesGameSettingMusicOff,
              width: 55.w,
              height: 55.w,
            ),
            SizedBox(height: 9.w),
            Text(
              S.of(context).setting_music,
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold),
            )
          ],
        ),
      ),
    );
  }
}

class _SettingVibration extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<SettingsToolModel, bool>(
      selector: (context, model) => model.vibrate,
      builder: (context, isPlay, child) => GestureDetector(
        onTap: () => Provider.of<SettingsToolModel>(context, listen: false).logic.onVibrate(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              isPlay ? R.assetsImagesGameSettingVibrationOn : R.assetsImagesGameSettingVibrationOff,
              width: 55.w,
              height: 55.w,
            ),
            SizedBox(height: 9.w),
            Text(
              S.of(context).setting_vibration,
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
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
                FeedbackUtil.click();
                Provider.of<GlobalModel>(context, listen: false).isShowCartoon = !isPlay;
              },
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    isPlay ? R.assetsImagesGameSettingCartoonOn : R.assetsImagesGameSettingCartoonOff,
                    width: 55.w,
                    height: 55.w,
                  ),
                  SizedBox(height: 9.w),
                  Text(
                    S.of(context).cartoon,
                    style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold),
                  )
                ],
              ),
            ));
  }
}
