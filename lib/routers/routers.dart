import 'package:bestBrain/routers/router_handler.dart';
import 'package:fluro/fluro.dart' as fluro;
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
  static String test = "page_test";
  static String storyEnd = "page_story_end";
  static String detective = "page_detective";
  static String jail = "page_jail";
  static String detectiveChangeTask = "page_detective_change_task";
  static String brushList = "page_brush_list";
  static String testDetective = "page_test_detective";
  static String internalAd = 'page_internal_ad';
  static String duckGrade = 'page_duck_grade';
  static String userAnswer = 'user_answer_page';

  static void configureRoutes(fluro.FluroRouter router) {
    router.notFoundHandler = fluro.Handler(handlerFunc: (BuildContext context, Map<String, List<String>> params) {
      debugPrint("ROUTE WAS NOT FOUND !!!");
      return;
    });
    router.define(root, handler: splashHandle);
    router.define(splash, handler: splashHandle, transitionType: fluro.TransitionType.fadeIn);
    router.define(home, handler: homeHandler, transitionType: fluro.TransitionType.fadeIn);
    router.define(game, handler: gameHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(store, handler: storeHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(signIn, handler: signInHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(gameComplete, handler: gameCompleteHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(html, handler: htmlHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(test, handler: testHandle, transitionType: fluro.TransitionType.cupertino);
    router.define(storyEnd, handler: storyEndHandle, transitionType: fluro.TransitionType.cupertino);
    router.define(detective, handler: detectiveHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(jail, handler: jailHandler, transitionType: fluro.TransitionType.fadeIn);
    router.define(detectiveChangeTask, handler: detectiveChangeTaskHandler, transitionType: fluro.TransitionType.transparent);
    router.define(brushList, handler: brushListHandle, transitionType: fluro.TransitionType.cupertino);
    router.define(testDetective, handler: testDetectiveHandle, transitionType: fluro.TransitionType.cupertino);
    router.define(internalAd, handler: internalAdHandler, transitionType: fluro.TransitionType.cupertino);
    router.define(duckGrade, handler: duckGradeHandle, transitionType: fluro.TransitionType.cupertino);
    router.define(userAnswer, handler: userAnswerHandle, transitionType: fluro.TransitionType.cupertino);
  }
}
