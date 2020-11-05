import 'dart:convert';

import 'package:bestBrain/config/provider_config.dart';
import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/pages/brush_list_page.dart';
import 'package:bestBrain/pages/detective_change_task_page/detective_change_task_page.dart';
import 'package:bestBrain/pages/detective_page/detective_page.dart';
import 'package:bestBrain/pages/game_complete_page.dart';
import 'package:bestBrain/pages/game_page.dart';
import 'package:bestBrain/pages/game_story_end_page.dart';
import 'package:bestBrain/pages/home_ball_page/home_ball_page.dart';
import 'package:bestBrain/pages/home_detective_page/home_detective_page.dart';
import 'package:bestBrain/pages/home_page/home_page.dart';
import 'package:bestBrain/pages/html_page.dart';
import 'package:bestBrain/pages/internal_ad_page/internal_ad_page.dart';
import 'package:bestBrain/pages/jail_page/jail_page.dart';
import 'package:bestBrain/pages/main_line_list_page/main_line_list_page.dart';
import 'package:bestBrain/pages/sign_in_page.dart';
import 'package:bestBrain/pages/splash_page.dart';
import 'package:bestBrain/pages/store_page.dart';
import 'package:bestBrain/pages/test_balls_page.dart';
import 'package:bestBrain/pages/test_detective_page.dart';
import 'package:bestBrain/pages/test_page.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/cupertino.dart';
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

var testBallsHandle = Handler(handlerFunc: (context, params) => TestBallsPage());

var detectiveHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getDetectiveModel(
    child: DetectivePage(),
    level: int.tryParse(params['level']?.first),
  ),
);

var jailHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getJailModel(
    child: JailPage(),
    peopleSvgPath: PeopleSvgPath.fromJson(json.decode(params['peopleSvgPath']?.first)),
    tag: params['tag']?.first,
  ),
);

var detectiveChangeTaskHandler = Handler(
  handlerFunc: (context, params) => DetectiveChangeTaskPage(
    currentTaskTitle: params['currentTaskTitle']?.first,
    currentTaskDesc: params['currentTaskDesc']?.first,
    currentPeopleSvgPath: params['currentPeopleSvgPath']?.first == null ? null : PeopleSvgPath.fromJson(json.decode(params['currentPeopleSvgPath']?.first)),
    currentPhotoImage: params['currentPhotoImage']?.first,
    nextTaskTitle: params['nextTaskTitle']?.first,
    nextTaskDesc: params['nextTaskDesc']?.first,
    nextPhotoImage: params['nextPhotoImage']?.first,
  ),
);

var brushListHandle = Handler(handlerFunc: (context, params) => ProviderConfig.instance.getBrushListModel(child: BrushListPage()));

var testDetectiveHandle = Handler(handlerFunc: (context, params) => TestDetectivePage());

var homeBallHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getHomeBallModel(
    child: HomeBallPage(),
  ),
);

var homeDetectiveHandler = Handler(
  handlerFunc: (context, params) => ProviderConfig.instance.getHomeDetectiveModel(
    child: HomeDetectivePage(),
  ),
);

var mainLineListHandler = Handler(
  handlerFunc: (context, params) {
    debugPrint('params: $params');
    return ProviderConfig.instance.getMainLineListModel(
      child: MainLineListPage(),
      initPage: int.tryParse(params['initPage']?.first),
    );
  },
);

var internalAdHandler = Handler(handlerFunc: (context, params) {
  var map = json.decode(params['adDetailLocal']?.first);

  return ProviderConfig.instance.getInternalAdModel(
    child: InternalAdPage(),
    adDetailLocal: AdDetailLocal.fromJson(map),
    seconds: int.tryParse(params['seconds']?.first),
  );
});
