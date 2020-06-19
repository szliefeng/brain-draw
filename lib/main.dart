import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:fluro/fluro.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'package:bestBrain/config/provider_config.dart';
import 'package:bestBrain/generated/i18n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/routers/application.dart';
import 'package:bestBrain/routers/routers.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/model/provider/pay_model.dart';

void main() async {
  if (inProduction) debugPrint = (String message, {int wrapWidth}) {};
  InAppPurchaseConnection.enablePendingPurchases();
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIOverlays([]);
  initUmeng();
  await SpUtil.getInstance();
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
    if (state == AppLifecycleState.resumed) {
      //从后台切到前台
      try {
        Provider.of<PayModel>(context, listen: false).logic.updateState();
      } catch (e) {}
    }
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<GlobalModel>(context, listen: false)..setContext(context);

    return OKToast(
        textStyle: TextStyle(fontSize: 19.0, color: Colors.white),
        backgroundColor: Colors.grey,
        radius: 10.0,
        textPadding: EdgeInsets.all(10),
        position: ToastPosition.bottom,
        child: Consumer<GlobalModel>(
          builder: (context, model, child) => MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'Flutter Demo',
            localizationsDelegates: const [
              S.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const <Locale>[
              Locale("en", ""),
              Locale("zh", ""),
            ],
            locale: model.currentLocale,
            onGenerateRoute: Application.router.generator,
            navigatorObservers: [RouteObserverProvider.of(context)],
            theme: ThemeData(
              primarySwatch: Colors.blue,
            ),
          ),
        ));
  }
}
