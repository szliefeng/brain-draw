import 'package:bestBrain/routers/router_handler.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

class Routes {
  static String root = "/";
  static String splash = "splash";
  static String home = "home";
  static String game = "game";
  static String gameComplete = "game_complete";
  static String store = "store";
  static String signIn = "signIn";
  static String html = "html";
  static String test = "test";

  static void configureRoutes(Router router) {
    router.notFoundHandler = Handler(handlerFunc: (BuildContext context, Map<String, List<String>> params) {
      debugPrint("ROUTE WAS NOT FOUND !!!");
      return;
    });
    router.define(root, handler: splashHandle);
    router.define(splash, handler: splashHandle, transitionType: TransitionType.native);
    router.define(home, handler: homeHandler, transitionType: TransitionType.native);
    router.define(game, handler: gameHandler, transitionType: TransitionType.cupertino);
    router.define(store, handler: storeHandler, transitionType: TransitionType.cupertino);
    router.define(signIn, handler: signInHandler, transitionType: TransitionType.cupertino);
    router.define(gameComplete, handler: gameCompleteHandler, transitionType: TransitionType.cupertino);
    router.define(html, handler: htmlHandler, transitionType: TransitionType.cupertino);
    router.define(test, handler: testHandle, transitionType: TransitionType.cupertino);
  }
}
