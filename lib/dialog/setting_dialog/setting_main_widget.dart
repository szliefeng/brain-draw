import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_feedback_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_language_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_muisc_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_rating_widget.dart';
import 'package:bestBrain/dialog/setting_dialog/setting_vibrator_widget.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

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
    return _Setting();
  }
}

class _Setting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(maxHeight: safetyHeight),
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(vertical: 30.w),
      child: SizedBox(
        width: 346.w,
        height: 557.w,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: AspectRatio(
                aspectRatio: 346 / 513,
                child: Stack(
                  children: [
                    Positioned.fill(child: Image.asset(R.assetsImagesSettingBg, fit: BoxFit.contain)),
                    Positioned(
                      left: 25.w,
                      right: 36.w,
                      top: 0,
                      bottom: 0,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            flex: 4,
                            child: Container(
                              alignment: Alignment(0.0, -0.15),
                              child: Text(
                                S.of(context).setting_set_up,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                    fontSize: 24.sp,
                                    color: Colors.black,
                                    fontWeight: getFontWeight(context),
                                    fontFamily: getFamilyName(context)),
                              ),
                            ),
                          ),
                          Expanded(flex: 3, child: SettingMusicWidget()),
                          Expanded(flex: 3, child: SettingVibratorWidget()),
                          Expanded(flex: 3, child: SettingRatingWidget()),
                          Expanded(flex: 3, child: SettingFeedBackWidget()),
                          Expanded(flex: 3, child: SettingLanguageWidget()),
                          Expanded(
                            flex: 2,
                            child: _PrivacyAndService(),
                          ),
                          Expanded(
                            flex: 2,
                            child: SizedBox(),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            ClickScaleWidget(
                onTap: () {
                  umengEvent(name: "setting_close");
                  FeedbackUtil.click();
                  Navigator.of(context).pop();
                },
                width: 44.w,
                height: 44.w,
                scale: 0.9,
                child: Image.asset(R.assetsImagesSettingClose, width: 44.w, height: 44.w))
          ],
        ),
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
                      fontSize: 12.sp,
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
                      fontSize: 12.sp,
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
      ],
    );
  }
}
