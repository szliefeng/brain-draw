import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/data_db_manager.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/show_interstitial_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/firebase_message_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_unity/flutter_unity.dart';
import 'package:provider/provider.dart';

class SplashPage extends StatefulWidget {
  @override
  _SplashPageState createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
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
    MusicPlayUtil.init(context);
    ///初始化firebase通知
    FirebaseMessageHelper.instance;

    Future.delayed(Duration(milliseconds: 2500), () async {
      await _recordUserSplash();
      await StatisticalOneDayUtils.instance.enterApp();

      var spUtil = await SpUtil.instance;
      var isFirstApp = spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? false;

      if (isFirstApp) {
        var bool = await checkSignInToday();
        if (bool) {
          PageConfig.instance.startSignInPage(context, isBackHome: "true");
        } else {
          PageConfig.instance.startHomePage(context);
        }
      } else {
        int customsPass = spUtil.getInt(SharedPreferencesKeys.customsPass) ?? 0;
        if (customsPass >= gameNormalList.length) {
          ///表示已通关
          PageConfig.instance.startGameCompletePage(context);
        } else {
          PageConfig.instance.startGamePage(context, isStartHome: "true", selectLevel: 0);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).setContext(context);
    Provider.of<AdMobModel>(context, listen: false).setContext(context);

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
                child: Image.asset(R.assetsImagesHomeBrainDraw, width: 300, height: 190),
              ),
              Align(
                alignment: Alignment(0.0, 0.8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).app_name,
                      style: TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                          fontWeight: getFontWeight(context),
                          fontFamily: getFamilyName(context)),
                    ),
                    SizedBox(height: 5),
                    Text(
                      S.of(context).splash_bottom_text,
                      style: TextStyle(fontSize: 14, color: Colors.grey),
                    )
                  ],
                ),
              ),
              Opacity(
                opacity: 0,
                child: UnityView(),
              ),
            ],
          ),
        ));
  }
}
