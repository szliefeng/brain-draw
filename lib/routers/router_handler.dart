import 'package:bestBrain/config/provider_config.dart';
import 'package:bestBrain/pages/game_page.dart';
import 'package:bestBrain/pages/home_page.dart';
import 'package:bestBrain/pages/html_page.dart';
import 'package:bestBrain/pages/test_page.dart';
import 'package:fluro/fluro.dart';

var homeHandler =
    Handler(handlerFunc: (context, params) => ProviderConfig.instance.getHome(child: HomePage()));

var gameHandler =
    Handler(handlerFunc: (context, params) => ProviderConfig.instance.getGame(child: GamePage()));

var htmlHandler = Handler(
  handlerFunc: (context, params) =>
      HtmlPage(title: params['title']?.first, path: params['path']?.first),
);

var testHandle = Handler(
  handlerFunc: (context,params) => TestPage()
);
