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
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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
  final int gameMode;

  _PromptDialog({this.gameMode});

  @override
  __PromptDialogState createState() => __PromptDialogState();
}

class __PromptDialogState extends State<_PromptDialog> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 2, sigmaY: 2),
        child: Container(
          alignment: Alignment(0.0, -0.1),
          padding: EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                constraints: BoxConstraints(maxWidth: 302 * 1.1, maxHeight: 268 * 1.1),
                child: AspectRatio(
                  aspectRatio: 302 / 268,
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
                          height: 40,
                          width: 100,
                          alignment: Alignment.center,
                          child: Text(
                            S.of(context).prompt,
                            maxLines: 1,
                            textAlign: TextAlign.center,
                            overflow: TextOverflow.visible,
                            style: TextStyle(
                              fontSize: 24,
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
                            InkWell(
                              onTap: () async {
                                FeedbackUtil.click();
                                var bool = await showRewarded(context, gameMode: widget.gameMode);
                                debugPrint("bool showRewarded -> $bool");
                                if (bool) {
                                  umengEvent(name: "click_prompt_reward", label: "gameMode: ${widget.gameMode}");
                                  Navigator.of(context).pop(bool);
                                }
                              },
                              child: Selector<AdMobModel, bool>(
                                selector: (context, model) => model.isRewarded,
                                builder: (context, isRewarded, child) => Container(
                                  width: 221,
                                  height: 73,
                                  padding: EdgeInsets.all(5),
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
                                            Image.asset(R.assetsImagesStoreLightBulb, width: 42, height: 42),
                                            SizedBox(width: 10),
                                            StrokeTextWidget(
                                              text: "+1",
                                              fontSize: 26,
                                              fontFamily: "baloob",
                                            ),
                                          ],
                                        )
                                      : Text(
                                          S.of(context).pleaseWait,
                                          maxLines: 1,
                                          overflow: TextOverflow.visible,
                                          style: TextStyle(
                                            fontSize: 20,
                                            color: Colors.black,
                                            fontFamily: getFamilyName(context),
                                            fontWeight: getFontWeight(context),
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 14,
                            ),
                            InkWell(
                              onTap: () {
                                umengEvent(name: "prompt_start_store");
                                FeedbackUtil.click();
                                Provider.of<GlobalModel>(context, listen: false)
                                  ..isGameToStore = true
                                  ..curPlayGameMode = widget.gameMode;
                                Navigator.of(context).pop(false);
                                PageConfig.instance.startStorePage(context);
                              },
                              child: Container(
                                width: 221,
                                height: 73,
                                padding: EdgeInsets.all(5),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    image: DecorationImage(image: AssetImage(R.assetsImagesPromptStoreBg))),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Image.asset(R.assetsImagesHomeStore, width: 42, height: 42),
                                    SizedBox(width: 10),
                                    StrokeTextWidget(
                                      text: S.of(context).store,
                                      fontSize: 20,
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
              ),
              SizedBox(height: 18),
              ClickScaleWidget(
                  onTap: () {
                    umengEvent(name: "prompt_close");
                    FeedbackUtil.click();
                    Navigator.of(context).pop(false);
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
