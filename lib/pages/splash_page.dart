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
import 'package:google_mobile_ads/google_mobile_ads.dart';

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

    await ConsentInit();

    await StatisticalOneDayUtils.instance.enterApp();
    _firstEnterApp = await checkFirstEnterApp();

    _initDone = true;
    startMain();
  }


  void ConsentInit(){
    // ConsentInformation.instance.reset();
    //
    // ConsentDebugSettings debugSettings = ConsentDebugSettings(
    //     debugGeography: DebugGeography.debugGeographyEea,
    //     testIdentifiers: ['4ECD4FCFB767975D6394ECDFE205584A']);
    //
    // final params = ConsentRequestParameters(consentDebugSettings: debugSettings);
    final params = ConsentRequestParameters();

    ConsentInformation.instance.requestConsentInfoUpdate(
      params,
          () async {
        // The consent information state was updated.
        // You are now ready to check if a form is available.
        if (await ConsentInformation.instance.isConsentFormAvailable()) {
          loadForm();
        }
      },
          (FormError error) {
        // Handle the error
      },
    );
  }

  void loadForm() {
    ConsentForm.loadConsentForm(
          (ConsentForm consentForm) async {
        var status = await ConsentInformation.instance.getConsentStatus();
        if (status == ConsentStatus.required) {
          consentForm.show(
                (FormError formError) {
              // Handle dismissal by reloading form
              loadForm();
            },
          );
        }
      },
          (formError) {
        // Handle the error
      },
    );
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
    var customsPass = spUtil.getInt(SharedPreferencesKeys.customsPass) ?? -1;
    return customsPass == -1;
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
        resizeToAvoidBottomInset: false,
        backgroundColor: Colors.white,
        body:
    ConstrainedBox(
    constraints: BoxConstraints.expand(),
    child:
    Stack(
          fit: StackFit.expand,
          children: [
            // Container(
            //   constraints: BoxConstraints(
            //   minWidth: 100,
            //   minHeight: 50,
            // ),
            //   child: Image.asset(R.assetsImagesSignInBg, fit: BoxFit.fill),
            // ),
            // Positioned.fill(
            //   child: Container(
            //     child: Image.asset(R.assetsImagesSignInBg, fit: BoxFit.fill),
            //   ),
            // ),
            Image.asset(R.assetsImagesSignInBg, fit: BoxFit.fill),
            Center(
              child: Container(
                width: 300,
                height: 388,
                alignment: Alignment.topCenter,
                child: Image.asset(R.assetsImagesHomeBrainDraw, width: 300, height: 191),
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
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    S.of(context).splash_bottom_text,
                    style: TextStyle(fontSize: 10, color: Colors.grey),
                  )
                ],
              ),
            ),
          ],
        ),
    ),
      ),
    );
  }
}
