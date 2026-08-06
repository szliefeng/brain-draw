import 'dart:ui';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/show_scale_rebound_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/ad_show_point_mixin.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future showPromptDialog(BuildContext context, int gameMode) {
  // WillPopScope  ;  onWillPop: () async => false  ; 禁止返回键关闭dialog
  return showScaleReboundDialog(
    routeName: "dialog_prompt",
    context: context,
    builder: (context) => WillPopScope(
      child: _PromptDialog(
        gameMode: gameMode,
      ),
      onWillPop: () async => false,
    ),
  );
}

class _PromptDialog extends StatefulWidget {
  final int? gameMode;

  _PromptDialog({this.gameMode});

  @override
  __PromptDialogState createState() => __PromptDialogState();
}

class __PromptDialogState extends State<_PromptDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Container(
        alignment: Alignment(0.0, -0.1),
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 302.w,
              height: 268.w,
              child: Stack(
                children: <Widget>[
                  Positioned.fill(
                      child: Image.asset(
                    R.assetsImagesPromptDialogBg,
                    fit: BoxFit.contain,
                  )),
                  Align(
                    alignment: Alignment.topCenter,
                    child: Container(
                      height: 40.w,
                      width: 100.w,
                      alignment: Alignment.center,
                      child: Text(
                        S.of(context).prompt,
                        maxLines: 1,
                        textAlign: TextAlign.center,
                        overflow: TextOverflow.visible,
                        style: TextStyle(
                          fontSize: 24.sp,
                          color: Colors.black,
                          fontFamily: getFamilyName(context),
                          fontWeight: getFontWeight(context),
                        ),
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment(0.0, 0.2),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: <Widget>[
                        AdShowPointWidget(
                          adType: '激励',
                          adPosition: '道具_游戏中获得灯泡道具',
                          child: InkWell(
                            onTap: () async {
                              FeedbackUtil.click();
                              var bool = await showRewarded(context, '道具_游戏中道具不足弹框观看激励广告获得灯泡道具', gameMode: widget.gameMode);
                              debugPrint("bool showRewarded -> $bool");
                              if (bool) {
                                umengEvent(name: "click_prompt_reward", label: "gameMode: ${widget.gameMode}");
                                Navigator.of(context).pop(bool);
                              }
                            },
                            child: Selector<AdMobModel, bool>(
                              selector: (context, model) => model.isRewarded,
                              builder: (context, isRewarded, child) => Container(
                                width: 221.w,
                                height: 73.w,
                                padding: EdgeInsets.all(5.w),
                                alignment: Alignment(0.0, 0.3),
                                decoration: BoxDecoration(
                                    image: DecorationImage(
                                        image: AssetImage(isRewarded
                                            ? R.assetsImagesPromptDialogHaveAdBg
                                            : R.assetsImagesPromptDialogNoAdBg))),
                                child: isRewarded
                                    ? Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Image.asset(R.assetsImagesStoreLightBulb, width: 42.w, height: 42.w),
                                          SizedBox(width: 10.w),
                                          StrokeTextWidget(
                                            text: "+1",
                                            fontSize: 26.sp,
                                            fontFamily: "baloob",
                                          ),
                                        ],
                                      )
                                    : Text(
                                        S.of(context).pleaseWait,
                                        maxLines: 1,
                                        overflow: TextOverflow.visible,
                                        style: TextStyle(
                                          fontSize: 20.sp,
                                          color: Colors.black,
                                          fontFamily: getFamilyName(context),
                                          fontWeight: getFontWeight(context),
                                        ),
                                      ),
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 14.w,
                        ),
                        InkWell(
                          onTap: () {
                            umengEvent(name: "prompt_start_store");
                            FeedbackUtil.click();
                            Provider.of<GlobalModel>(context, listen: false)
                              ..isGameToStore = true
                              ..curPlayGameMode = widget.gameMode!;
                            Navigator.of(context).pop(false);
                            PageConfig.instance.startStorePage(context);
                          },
                          child: Container(
                            width: 221.w,
                            height: 73.w,
                            padding: EdgeInsets.all(5.w),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                image: DecorationImage(image: AssetImage(R.assetsImagesPromptStoreBg))),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Image.asset(R.assetsImagesHomeStore, width: 42.w, height: 42.w),
                                SizedBox(width: 10.w),
                                StrokeTextWidget(
                                  text: S.of(context).store,
                                  fontSize: 20.sp,
                                  fontFamily: getFamilyName(context),
                                  fontWeight: getFontWeight(context),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            SizedBox(height: 18.w),
            ClickScaleWidget(
                onTap: () {
                  umengEvent(name: "prompt_close");
                  FeedbackUtil.click();
                  Navigator.of(context).pop(false);
                },
                width: 44.w,
                height: 44.w,
                scale: 0.9,
                child: Image.asset(R.assetsImagesSettingClose, fit: BoxFit.contain,))
          ],
        ),
      ),
    );
  }
}
