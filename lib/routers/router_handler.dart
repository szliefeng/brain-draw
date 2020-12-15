import 'dart:convert';

import 'package:bestBrain/config/provider_config.dart';
import 'package:bestBrain/pages/brush_list_page.dart';
import 'package:bestBrain/pages/game_complete_page.dart';
import 'package:bestBrain/pages/game_page.dart';
import 'package:bestBrain/pages/game_story_end_page.dart';
import 'package:bestBrain/pages/home_page/home_page.dart';
import 'package:bestBrain/pages/html_page.dart';
import 'package:bestBrain/pages/internal_ad_page/internal_ad_page.dart';
import 'package:bestBrain/pages/sign_in_page.dart';
import 'package:bestBrain/pages/splash_page.dart';
import 'package:bestBrain/pages/store_page.dart';
import 'package:bestBrain/pages/test_page.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

var splashHandle = Handler(handlerFunc: (context, params) => SplashPage());

var homeHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getHome(
    child: HomePage(),
  ),
);

var gameHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getGame(
    child: GamePage(),
    level: int.tryParse(params['level']?.first),
    gameMode: int.tryParse(params['gameMode']?.first),
    startGameMode: int.tryParse(params['startGameMode']?.first),
  ),
);

var gameCompleteHandler = Handler(
  handlerFunc: (context, params) => GameCompletePage(
    gameModel: int.tryParse(params['gameModel']?.first),
  ),
);

var storeHandler = Handler(handlerFunc: (context, params) => StorePage());

var signInHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getSignIn(
    child: SignInPage(),
  ),
);

var htmlHandler = Handler(
  handlerFunc: (context, params) => HtmlPage(title: params['title']?.first, path: params['path']?.first),
);

var testHandle = Handler(handlerFunc: (context, params) => TestPage());

var storyEndHandle = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getGameStoryEnd(
    child: GameStoryEndPage(int.tryParse(params['index']?.first)),
  ),
);

var brushListHandle = Handler(handlerFunc: (context, params) => ProviderConfig.instance.getBrushListModel(child: BrushListPage()));

var internalAdHandler = Handler(handlerFunc: (context, params) {
  var map = json.decode(params['adDetailLocal']?.first);

  return ProviderConfig.instance.getInternalAdModel(
    child: InternalAdPage(),
    adDetailLocal: AdDetailLocal.fromJson(map),
    seconds: int.tryParse(params['seconds']?.first),
  );
});
