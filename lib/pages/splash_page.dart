import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/db/data_db_manager.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/firebase_message_helper.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  Timer _timer;

  Future _recordUserSplash() async {
    if (!await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.userSplash)) {
      umengEvent(name: "user_splash");
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.userSplash);
    }
  }

  @override
  void initState() {
    super.initState();
    umengEvent(name: "splash_init");
    AdjustHelper.initAdJust();
    DataDbManager().init();
    UserDbManager().init();

    ///初始化firebase通知
    FirebaseMessageHelper.instance;

    _timer = Timer(const Duration(milliseconds: 2500), () async {
      await _recordUserSplash();
      await StatisticalOneDayUtils.instance.enterApp();

      PageConfig.instance.startHomePage(context, replace: true);
      if (await checkFirstEnterApp()) {
        await PageConfig.instance.startNormalGamePage(context);
      }
    });
  }

  Future<bool> checkFirstEnterApp() async {
    var spUtil = await SpUtil.instance;
    return spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? true;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // if (Device.get().isTablet) {
    //   ScreenUtil.init(context, designSize: Size(720, 1280));
    // } else {
      ScreenUtil.init(context, designSize: Size(360, 640));
    // }

    return WillPopScope(
        onWillPop: () async {
          return false;
        },
        child: Scaffold(
          resizeToAvoidBottomPadding: false,
          backgroundColor: Color(0xfff1f1f1),
          body: Stack(
            children: [
              Align(
                alignment: Alignment(0.0, -0.4),
                child: Image.asset(R.assetsImagesHomeBrainDraw, width: 300.tws_1_5, height: 190.tws_1_5),
              ),
              Align(
                alignment: Alignment(0.0, 0.8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).app_name,
                      style: TextStyle(fontSize: 20.sp, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
                    ),
                    SizedBox(height: 5.w),
                    Text(
                      S.of(context).splash_bottom_text,
                      style: TextStyle(fontSize: 14.sp, color: Colors.grey),
                    )
                  ],
                ),
              ),
            ],
          ),
        ));
  }
}
