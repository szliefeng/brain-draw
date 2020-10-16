import 'dart:async';
import 'dart:io';

import 'package:adjust_sdk/adjust.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:fluro/fluro.dart' as fluro;
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'package:bestBrain/config/provider_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/routers/application.dart';
import 'package:bestBrain/routers/routers.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/analytics_helper.dart' as Analytics;

import 'generated/l10n.dart';

void main() async{
  if (inProduction) debugPrint = (String message, {int wrapWidth}) {};
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isIOS) {
    SystemChrome.setEnabledSystemUIOverlays([]);
  }

  await Firebase.initializeApp();
  //true才会上传
  FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(isRelease);
  FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterError;

  initUmeng();
  runZoned(() {
    runApp(ProviderConfig.instance.getGlobal(
      child: MyApp(),
    ));
  }, onError: FirebaseCrashlytics.instance.recordError);
}

class MyApp extends StatefulWidget {
  MyApp() {
    final router = fluro.Router();
    Routes.configureRoutes(router);
    Application.router = router;
  }

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> with TickerProviderStateMixin, WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    MusicPlayUtil.audioPlayer?.release();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.inactive:
        MusicPlayUtil.audioPlayer?.pause();
        break;
      case AppLifecycleState.resumed:
        Adjust.onResume();
        MusicPlayUtil.onResumeBackgroundMusic(context);
        //从后台切到前台
        try {
          Provider.of<PayModel>(context, listen: false).logic.updateState();
        } catch (e) {}
        break;
      case AppLifecycleState.paused:
        Adjust.onPause();
        MusicPlayUtil.audioPlayer?.pause();
        break;
      case AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<GlobalModel>(context, listen: false)..setContext(context);
    Provider.of<RemoteConfigModel>(context, listen: false)..setupRemoteConfig(context);

    return Selector<GlobalModel, Locale>(
      selector: (context, model) => model.currentLocale,
      builder: (context, local, child) => MediaQuery(
        data: MediaQueryData.fromWindow(WidgetsBinding.instance.window).copyWith(textScaleFactor: 1),
        child: OKToast(
          textStyle: TextStyle(fontSize: 16.0, color: Colors.white),
          textPadding: EdgeInsets.all(10),
          position: ToastPosition.bottom,
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
//            showPerformanceOverlay: inProduction ? false : true,
            title: "Brain Draw",
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: S.delegate.supportedLocales,
//              supportedLocales: [
//                const Locale("en"),
//                const Locale("de"),
//                const Locale("es"),
//                const Locale("fr"),
////              const Locale("it"),
//                const Locale("ja"),
//                const Locale("ko"),
//                const Locale("pt"),
//                const Locale("ru"),
//                const Locale("zh"),
//                const Locale("zh", "TW"),
//                const Locale("vi"),
//              ],
            locale: local,
            onGenerateRoute: Application.router.generator,
            navigatorObservers: [
              RouteObserverProvider.of(context),
              Analytics.observer,
            ],
          ),
        ),
      ),
    );
  }
}
