import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_feedback_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_language_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_muisc_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_rating_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_vibrator_widget.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingMainWidget extends StatefulWidget {
  @override
  _SettingMainWidgetState createState() => _SettingMainWidgetState();
}

class _SettingMainWidgetState extends State<SettingMainWidget> {
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      Provider.of<SettingDialogModel>(context, listen: false).initLocale(context);
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment(0.0, -0.1),
      padding: EdgeInsets.symmetric(horizontal: 14),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            constraints: BoxConstraints(maxWidth: 346 * 1.1, maxHeight: 507 * 1.1),
            child: AspectRatio(
              aspectRatio: 346 / 507,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(R.assetsImagesSettingBg, fit: BoxFit.contain)),
                  Align(
                    alignment: Alignment(0, -0.90),
                    child: Container(
                      height: 45,
                      alignment: Alignment.center,
                      child: Text(
                        S.of(context).setting_set_up,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            fontSize: 24,
                            color: Colors.black,
                            fontWeight: getFontWeight(context),
                            fontFamily: getFamilyName(context)),
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                        left: min(MediaQuery.of(context).size.width / 10, 45),
                        right: min(MediaQuery.of(context).size.width / 9, 36),
                        top: 80,
                        bottom: 20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Expanded(flex: 1, child: SettingMusicWidget()),
                        Expanded(flex: 1, child: SettingVibratorWidget()),
                        Expanded(flex: 1, child: SettingRatingWidget()),
                        Expanded(flex: 1, child: SettingFeedBackWidget()),
                        Expanded(flex: 1, child: SettingLanguageWidget()),
                        Expanded(
                          flex: 1,
                          child: _PrivacyAndService(),
                        )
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
    );
  }
}

class _PrivacyAndService extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Row(
          children: [
            Expanded(
              flex: 1,
              child: Center(
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    PageConfig.instance.startTermsPage(context);
                  },
                  child: Text(
                    S.of(context).terms,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: getFontWeight(context),
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.black,
                      fontFamily: getFamilyName(context),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Center(
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    PageConfig.instance.startPrivacyPage(context);
                  },
                  child: Text(
                    S.of(context).privacy,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.black,
                      fontWeight: getFontWeight(context),
                      fontFamily: getFamilyName(context),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
        SizedBox(height: 15),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Expanded(
              flex: 1,
              child: Center(
                child: InkWell(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  onTap: () {
                    Provider.of<PayModel>(context, listen: false).logic.restorePurchase();
                  },
                  child: Text(
                    S.of(context).restore_purchase,
                    maxLines: 1,
                    overflow: TextOverflow.visible,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: getFontWeight(context),
                      decoration: TextDecoration.underline,
                      decorationColor: Colors.black,
                      fontFamily: getFamilyName(context),
                    ),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Container(),
            )
          ],
        ),
      ],
    );
  }
}
