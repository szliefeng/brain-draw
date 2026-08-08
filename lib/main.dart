import 'dart:async';
import 'dart:io';

import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/provider_config.dart';
import 'package:bestBrain/model/db/data_db_manager.dart';
import 'package:bestBrain/model/db/user_db_manager.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/routers/application.dart';
import 'package:bestBrain/routers/routers.dart';
import 'package:bestBrain/utils/analytics_helper.dart' as Analytics;
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:fluro/fluro.dart' as fluro;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'generated/l10n.dart';

FirebaseCrashlytics? _crashlytics;

void main() {
  runZonedGuarded(() async {
    if (inProduction) debugPrint = (String? message, {int? wrapWidth}) {};
    WidgetsFlutterBinding.ensureInitialized();

    if (Platform.isIOS) {
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    }

    await Firebase.initializeApp();
    await SpUtil.instance;

    //true才会上传
    _crashlytics = FirebaseCrashlytics.instance;
    _crashlytics!.setCrashlyticsCollectionEnabled(isRelease);
    FlutterError.onError = _crashlytics!.recordFlutterError;

    initUmeng();
    DataDbManager().init();
    UserDbManager().init();

    runApp(ProviderConfig.instance.getGlobal(
      child: MyApp(),
    ));
  }, (error, stack) {
    _crashlytics?.recordError(error, stack);
  });
}

class MyApp extends StatefulWidget {
  MyApp() {
    final router = fluro.FluroRouter();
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
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    switch (state) {
      case AppLifecycleState.inactive:
        break;
      case AppLifecycleState.resumed:
        //从后台切到前台
        try {
          Provider.of<PayModel>(context, listen: false).logic.updateState();
        } catch (e) {}
        break;
      case AppLifecycleState.paused:
        break;
      case AppLifecycleState.detached:
        break;
      case AppLifecycleState.hidden:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<GlobalModel>(context, listen: false)..setContext(context);
    Provider.of<RemoteConfigModel>(context, listen: false)..setupRemoteConfig(context);
    Provider.of<PlayerModel>(context, listen: false).setContext(context);

    return Selector<GlobalModel, Locale>(
      selector: (context, model) => model.currentLocale ?? const Locale('en'),
      builder: (context, local, child) => OKToast(
        textStyle: TextStyle(fontSize: 16.0, color: Colors.white),
        textPadding: EdgeInsets.all(10),
        position: ToastPosition.bottom,
        child: MaterialApp(
          title: "Brain Draw",
          localizationsDelegates: const [
            S.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: S.delegate.supportedLocales,
          locale: local,
          onGenerateRoute: Application.router.generator,
          navigatorObservers: [
            RouteObserverProvider.of(context),
            Analytics.observer,
          ],
        ),
      ),
    );
  }
}
