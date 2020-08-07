import 'dart:io';

import 'package:adjust_sdk/adjust.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:fluro/fluro.dart';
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

void main() {
  if (inProduction) debugPrint = (String message, {int wrapWidth}) {};
  WidgetsFlutterBinding.ensureInitialized();
  InAppPurchaseConnection.enablePendingPurchases();
  if (Platform.isIOS) {
    SystemChrome.setEnabledSystemUIOverlays([]);
  }
  initUmeng();
  runApp(ProviderConfig.instance.getGlobal(
    child: MyApp(),
  ));
}

class MyApp extends StatefulWidget {
  MyApp() {
    final router = Router();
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
        Adjust.onResume();
        //从后台切到前台
        try {
          Provider.of<PayModel>(context, listen: false).logic.updateState();
        } catch (e) {}
        break;
      case AppLifecycleState.paused:
        Adjust.onPause();
        break;
      case AppLifecycleState.detached:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<GlobalModel>(context, listen: false)..setContext(context);
    Provider.of<RemoteConfigModel>(context,listen: false)..setupRemoteConfig();

    return MediaQuery(
      data: MediaQueryData.fromWindow(WidgetsBinding.instance.window).copyWith(textScaleFactor: 1),
      child: OKToast(
          textStyle: TextStyle(fontSize: 16.0, color: Colors.white),
          textPadding: EdgeInsets.all(10),
          position: ToastPosition.bottom,
          child: Consumer<GlobalModel>(
            builder: (context, model, child) => MaterialApp(
              debugShowCheckedModeBanner: false,
//            showPerformanceOverlay: inProduction ? false : true,
              title: "Brain Draw",
              localizationsDelegates: const [
                S.delegate,
                GlobalMaterialLocalizations.delegate,
                GlobalCupertinoLocalizations.delegate,
                GlobalWidgetsLocalizations.delegate,
              ],
              supportedLocales: [
                const Locale("en"),
                const Locale("de"),
                const Locale("es"),
                const Locale("fr"),
//              const Locale("it"),
                const Locale("ja"),
                const Locale("ko"),
                const Locale("pt"),
                const Locale("ru"),
                const Locale("zh"),
                const Locale("zh", "TW"),
                const Locale("vi"),
              ],
              locale: model.currentLocale,
              onGenerateRoute: Application.router.generator,
              navigatorObservers: [
                RouteObserverProvider.of(context),
                Analytics.observer,
              ],
            ),
          )),
    );
  }
}
