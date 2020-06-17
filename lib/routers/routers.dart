import 'package:bestBrain/routers/router_handler.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';

class Routes {
  static String root = "/";
  static String home = 'home';
  static String game = 'game';
  static String html = '/html';

  static void configureRoutes(Router router) {
    router.notFoundHandler =
        Handler(handlerFunc: (BuildContext context, Map<String, List<String>> params) {
      debugPrint("ROUTE WAS NOT FOUND !!!");
      return;
    });
    router.define(root, handler: gameHandler);
    router.define(home, handler: homeHandler, transitionType: TransitionType.native);
    router.define(game, handler: gameHandler, transitionType: TransitionType.native);
    router.define(html, handler: htmlHandler, transitionType: TransitionType.native);
  }
}
