import 'dart:convert';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/bean/people_svg_path.dart';
import 'package:bestBrain/model/event/event_bus.dart';
import 'package:bestBrain/model/event/home_event.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:flutter/cupertino.dart';

import 'package:bestBrain/routers/application.dart';
import 'package:bestBrain/routers/routers.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

class PageConfig {
  factory PageConfig() => _getInstance();

  static PageConfig get instance => _getInstance();

  static PageConfig _instance;

  static PageConfig _getInstance() {
    if (_instance == null) {
      _instance = PageConfig._internal();
    }
    return _instance;
  }

  PageConfig._internal();

  Future startHomePage(BuildContext context, {bool replace = false}) {
    return Application.router.navigateTo(context, '${Routes.home}', replace: replace);
  }

  Future startGamePage(BuildContext context, {int selectLevel, int gameMode = normalMode, bool replace = false}) {
    return Application.router.navigateTo(
      context,
      '${Routes.game}?level=${Uri.encodeComponent('$selectLevel')}&&gameMode=${Uri.encodeComponent('$gameMode')}',
      replace: replace,
    );
  }

  Future startPetRewardedLevelPage(BuildContext context, {int selectLevel, int startGameMode, int gameMode = petRewardedLevelMode, bool replace = false}) {
    startGameMode ??= gameMode;
    return Application.router.navigateTo(
      context,
      '${Routes.game}?level=${Uri.encodeComponent('$selectLevel')}&&startGameMode=$startGameMode&&gameMode=${Uri.encodeComponent('$gameMode')}',
      replace: replace,
    );
  }

  Future startNormalGamePage(BuildContext context, {bool replace = false}) async {
    var sp = await SpUtil.instance;
    int customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    if (customsPass >= gameNormalList.length) {
      startGameCompletePage(context, gameModel: normalMode, replace: replace);
    } else {
      startGamePage(context, selectLevel: customsPass, gameMode: normalMode, replace: replace);
    }
  }

  Future startGameCompletePage(BuildContext context, {bool replace = false, int gameModel = normalMode}) {
    return Application.router.navigateTo(context, '${Routes.gameComplete}?gameModel=$gameModel', replace: replace);
  }

  Future startStorePage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.store}');
  }

  Future startSignInPage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.signIn}');
  }

  Future startPrivacyPage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.html}?title=${Uri.encodeComponent(S.of(context).privacy)}&&path=${Uri.encodeComponent('assets/html/privacy.html')}');
  }

  Future startTermsPage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.html}?title=${Uri.encodeComponent(S.of(context).terms)}&&path=${Uri.encodeComponent('assets/html/terms.html')}');
  }

  Future startTestPage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.test}');
  }

  Future startStoryEndPage(BuildContext context, int index, {int page = 1, bool replace = true}) {
    return Application.router.navigateTo(context, '${Routes.storyEnd}?index=${Uri.encodeComponent('$index')}&&page=${Uri.encodeComponent('$page')}', replace: replace);
  }

  Future startBrushListPage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.brushList}');
  }

  Future startDetectivePage(BuildContext context, {@required int level}) {
    return Application.router.navigateTo(context, '${Routes.detective}?level=$level');
  }

  Future startJailPage(BuildContext context, {@required PeopleSvgPath peopleSvgPath, @required String tag, bool replace = true}) {
    return Application.router.navigateTo(context, '${Routes.jail}?peopleSvgPath=${Uri.encodeComponent(json.encode(peopleSvgPath.toJson()))}&&tag=$tag', replace: replace);
  }

  Future startDuckGradePage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.duckGrade}');
  }

  Future startUserAnswerPage(BuildContext context, {@required int level}) {
    return Application.router.navigateTo(context, '${Routes.userAnswer}?level=$level');
  }

  Future startDetectiveChangeTaskPage(
    BuildContext context, {
    @required String currentTaskTitle,
    @required String currentTaskDesc,
    @required PeopleSvgPath currentPeopleSvgPath,
    String currentPhotoImage,
    @required String nextTaskTitle,
    @required String nextTaskDesc,
    String nextPhotoImage,
  }) {
    var params =
        'currentTaskTitle=${Uri.encodeComponent(currentTaskTitle)}&&currentTaskDesc=${Uri.encodeComponent(currentTaskDesc)}&&currentPhotoImage=${Uri.encodeComponent(currentPhotoImage ?? '')}&&nextTaskTitle=${Uri.encodeComponent(nextTaskTitle)}&&nextTaskDesc=${Uri.encodeComponent(nextTaskDesc)}&&nextPhotoImage=${Uri.encodeComponent(nextPhotoImage ?? '')}';

    if (currentPeopleSvgPath != null) params += '&&currentPeopleSvgPath=${Uri.encodeComponent(json.encode(currentPeopleSvgPath.toJson()))}';

    return Application.router.navigateTo(
      context,
      '${Routes.detectiveChangeTask}?$params',
      transitionDuration: const Duration(milliseconds: 500),
    );
  }

  Future startTestDetectivePage(BuildContext context) {
    return Application.router.navigateTo(context, '${Routes.testDetective}');
  }

  Future startInternalAdPage(BuildContext context, {@required AdDetailLocal adDetailLocal, int seconds = -1}) {
    return Application.router.navigateTo(context, '${Routes.internalAd}?adDetailLocal=${Uri.encodeComponent(json.encode(adDetailLocal.toJson()))}&&seconds=$seconds');
  }

  void popToHomePet(BuildContext context) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_PET_EDIT));
  }

  void popToHomePetEggRotate(BuildContext context) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_PET_EDIT_EGG_ROTATE));
  }

  void popToHomePetEggBroken(BuildContext context) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_PET_EDIT_EGG_BROKEN));
  }

  void popToHomeMainLine(BuildContext context) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_MAIN_LINE));
  }

  void popToHomeMainLineStory(BuildContext context, {int index = 0}) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_MAIN_LINE_STORY, data: index));
  }

  void popToHomeDetective(BuildContext context) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_DETECTIVE));
  }

  //游戏页面 返回弹框 点击返回首页
  void popToHomeFromGame(BuildContext context){
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_FROM_GAME));
  }

  ///鸭鸭关卡返回后显示位置
  void popToHomeUnLockPetLocation(BuildContext context) {
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_SHOW_UNLOCK_PET_LOCATION));
  }

  void popToHomeShowUpgradeScene(BuildContext context){
    popToHome(context);
    eventBus.fire(HomeEvent(EVENT_HOME_SHOW_UPGRADE_SCENE_TIP));
  }

  void popToHome(BuildContext context) {
    Navigator.popUntil(context, ModalRoute.withName(Routes.home));
  }
}
