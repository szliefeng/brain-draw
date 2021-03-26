import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/erase_pixels_helper.dart';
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
  bool _firstEnterApp;
  bool _initDone = false;
  bool _timeDone = false;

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

    _timer = Timer(const Duration(milliseconds: 2500), () async {
      _timeDone = true;
      startMain();
    });

    init();
  }

  void init() async {
    await ErasePixelsHelper.instance.init();

    await _recordUserSplash();
    await StatisticalOneDayUtils.instance.enterApp();
    _firstEnterApp = await checkFirstEnterApp();

    _initDone = true;
    startMain();
  }

  void startMain() {
    if (!_initDone || !_timeDone) return;

    PageConfig.instance.startHomePage(context, replace: true);
    if (_firstEnterApp) {
      PageConfig.instance.startNormalGamePage(context);
    }
  }

  Future<bool> checkFirstEnterApp() async {
    var spUtil = await SpUtil.instance;
    var isFirstApp = spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? true;
    var customsPass = spUtil.getInt(SharedPreferencesKeys.customsPass) ?? -1;
    return isFirstApp && customsPass == -1;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (Device.get().isTablet) {
      ScreenUtil.init(context, designSize: Size(720, 1280));
    } else {
      ScreenUtil.init(context, designSize: Size(360, 640));
    }

    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Colors.white,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(R.assetsImagesSignInBg, fit: BoxFit.fill),
            // Align(
            //   alignment: Alignment(0.0, -0.3),
            //   child: Image.asset(R.assetsImagesHomeBrainDraw, width: 302, height: 143),
            // ),
            Center(
              child: Container(
                width: 302,
                height: 300,
                alignment: Alignment.topCenter,
                child: Image.asset(R.assetsImagesHomeBrainDraw, width: 302, height: 143),
              ),
            ),
            Align(
              alignment: Alignment(0.0, 0.9),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    S.of(context).app_name,
                    style: TextStyle(
                      fontSize: 20.sp,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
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
      ),
    );
  }
}
