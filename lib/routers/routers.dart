import 'package:bestBrain/routers/router_handler.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

class Routes {
  static String root = "/";
  static String splash = "page_splash";
  static String home = "page_home";
  static String game = "page_game";
  static String gameComplete = "page_game_complete";
  static String store = "page_store";
  static String signIn = "page_signIn";
  static String html = "page_html";
  static String levelList = "page_level_list";
  static String test = "page_test";
  static String storyEnd = "page_story_end";

  static void configureRoutes(Router router) {
    router.notFoundHandler = Handler(handlerFunc: (BuildContext context, Map<String, List<String>> params) {
      debugPrint("ROUTE WAS NOT FOUND !!!");
      return;
    });
    router.define(root, handler: splashHandle);
    router.define(splash, handler: splashHandle, transitionType: TransitionType.material);
    router.define(home, handler: homeHandler, transitionType: TransitionType.material);
    router.define(game, handler: gameHandler, transitionType: TransitionType.cupertino);
    router.define(store, handler: storeHandler, transitionType: TransitionType.cupertino);
    router.define(signIn, handler: signInHandler, transitionType: TransitionType.material);
    router.define(gameComplete, handler: gameCompleteHandler, transitionType: TransitionType.cupertino);
    router.define(html, handler: htmlHandler, transitionType: TransitionType.cupertino);
    router.define(levelList, handler: levelListHandler, transitionType: TransitionType.material);
    router.define(test, handler: testHandle, transitionType: TransitionType.cupertino);
    router.define(storyEnd, handler:storyEndHandle,transitionType: TransitionType.cupertino);
  }
}
