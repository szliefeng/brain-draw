import 'dart:async';

import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/christmas_guide_dialog.dart';
import 'package:bestBrain/dialog/pet_task_dialog/pet_family_task_dialog.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/dialog/upgrade_no_coin_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/event/event_bus.dart';
import 'package:bestBrain/model/event/home_event.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_tutorial_step1.dart';
import 'package:bestBrain/pages/home_page/child/home_tutorial_step2.dart';
import 'package:bestBrain/pages/home_page/child/home_tutorial_step3.dart';
import 'package:bestBrain/pages/home_page/child/story_tutorial.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/open_scroll_tutorial/open_scroll_tutorial.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/cupertino.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:tutorial_coach_mark/animated_focus_light.dart';
import 'package:tutorial_coach_mark/target_position.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark_widget.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomeLogic {
  HomeModel _model;

  StreamSubscription _streamSubscription;

  Timer _tabTipTimer;

  HomeLogic(this._model);

  void initEventBus() {
    eventBus.on<HomeEvent>().listen((event) {
      switch (event.id) {
        case EVENT_HOME_PET_EDIT:
          _model.page = PAGE_PET;
          _model.homePetModel.logic.showPetBroken();
          _model.refresh();
          break;
        case EVENT_HOME_PET_EDIT_EGG_ROTATE:
          _model.page = PAGE_PET;
          _model.eggController?.forward(from: 0);
          _model.refresh();
          break;
        case EVENT_HOME_PET_EDIT_EGG_BROKEN:
          _model.page = PAGE_PET;
          _model.isShowPetContinue = true;
          _model.refresh();
          break;
        case EVENT_HOME_MAIN_LINE:
          _model.page = PAGE_MAIN_LINE;
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_MAIN_LINE_STORY:
          _model.page = PAGE_STORY;
          if (event.data != null) _model.storyListModel.scrollToIndex(event.data);
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_DETECTIVE:
          _model.page = PAGE_DETECTIVE;
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_SHOW_STORY_TUTORIAL:
          showStoryTutorial();
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_FROM_GAME:
          popFromGame();
          _exitPetEdit();
          _model.refresh();
          break;
        case EVENT_HOME_SHOW_UNLOCK_PET_LOCATION:
          _model.page = PAGE_PET;
          debugPrint('显示鸭子位置');

          var level = _model.petRewardedLevelModel.level ?? 0;
          umengEvent(name: 'unlock_pet_num', label: '$level');
          _model.homeSceneModel.logic.showPetRewardedTip(level);
          _model.refresh();
          break;
      }
    });
  }

  Future autoTask() async {
    if(await checkFirstEnterApp()) return;

    // if (await showStoryTutorial()) return;

    // if (await _model.homePetModel.logic.showPetBroken()) return;

    // if (await showHomeTutorial()) return;

    if (await showChristmas()) return;

    if (await checkSignInToday()) await PageConfig.instance.startSignInPage(_model.context);

    lastAutoTask();
  }

  //在autoTask之后执行   出了别的引导则不弹（圣诞弹框）
  Future lastAutoTask() async {
    _model.homePetModel.logic.showPetWelcome();
  }

  Future<bool> showChristmas() async{
    var spUtil = await SpUtil.instance;
    var isShow = spUtil.getBool(SharedPreferencesKeys.isShowChristmas) ?? false;
    if(!isShow && Provider.of<RemoteConfigModel>(_model.context, listen: false).showChristmasEntrance) {
      umengEvent(name: 'home_show_christmas_guide');
      await showChristmasGuideDialog(_model.context);
      spUtil.putBool(SharedPreferencesKeys.isShowChristmas, true);
      return true;
    }
    return false;
  }

  //从游戏页面返回到首页
  void popFromGame() async {
    // if (await showStoryTutorial()) return;
    //返回首页时只弹剧情引导 不弹首页引导
    if (await _model.homePetModel.logic.showPetBroken()) return;
  }

  Future<bool> checkFirstEnterApp() async {
    var spUtil = await SpUtil.instance;
    return spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? true;
  }

  void onSettings() async {
    umengEvent(name: "click_setting");
    FeedbackUtil.click();

    // await showInterstitial(_model.context, '内容_首页打开设置');
    showSettingDialog(_model.context);
  }

  void onPen() {
    umengEvent(name: "click_pen_list");
    FeedbackUtil.click();

    PageConfig.instance.startBrushListPage(_model.context);
  }

  void onSignIn() {
    umengEvent(name: "home_click_sign_in");
    FeedbackUtil.click();

    PageConfig.instance.startSignInPage(_model.context);
  }

  void onPetTask() {
    umengEvent(name: "home_click_pet_task");
    FeedbackUtil.click();

    showPetFamilyTaskDialog(_model.context);
  }

  void onStore() {
    umengEvent(name: "home_click_store_page");
    FeedbackUtil.click();

    _model.globalModel.isGameToStore = false;
    PageConfig.instance.startStorePage(_model.context);
  }

  void onEnterPetEdit() {
    if (_model.isPetEditPage) return;

    _model.tabDetectiveTipController?.reverse();
    _model.homePetModel.logic.reverseTip();

    _enterPetEdit();
    _model.refresh();
  }

  void _enterPetEdit() {
    _model.isPetEditPage = true;
    _model.petEditController?.forward();
  }

  void onExitPetEdit() {
    _exitPetEdit();
    _model.refresh();
  }

  void _exitPetEdit() {
    _model.isPetEditPage = false;
    _model.isShowPetContinue = false;
    _model.petEditController?.reverse();
  }

  void onContinue() {
    FeedbackUtil.click();

    PageConfig.instance.startNormalGamePage(_model.context);

    _model.isShowPetContinue = false;
  }

  void onChangePage(int page, {bool isDoSomeThing = true}) {
    if (_model.page == page) return;

    if (isDoSomeThing) {
      switch (page) {
        case PAGE_PET:
          playWave();
          _model.homePetModel.logic.showPetGuide();
          break;
      }
    }

    _model.page = page;
    _model.refresh();
  }

  Future<bool> onWillPop() async {
    if (_model.isPetEditPage) {
      onExitPetEdit();
      return false;
    }

    return true;
  }

  Future<bool> showHomeTutorial({bool test = false}) async {
    var completer = Completer<bool>();

    var sp = await SpUtil.instance;
    if (!test) {
      var homeTutorial = sp.getBool(SharedPreferencesKeys.homeTutorial) ?? false;
      if (homeTutorial) return false;

      umengEvent(name: 'show_home_tutorial');
    }

    _model.adMobModel.logic.updateAllowBannerStatus(false);

    TutorialCoachMark(_model.context, opacityShadow: 0.76, paddingFocus: 0, targets: [
      TargetFocus(
        keyTarget: _model.petTabKey,
        fullScreenTap: true,
        identify: 1,
        contents: [
          ContentTarget(child: HomeTutorialStep1()),
        ],
      ),
      TargetFocus(
        keyTarget: _model.groupTabKey,
        identify: 2,
        shape: ShapeLightFocus.RRect,
        radius: 65.w,
        fullScreenTap: true,
        contents: [
          ContentTarget(child: HomeTutorialStep2()),
        ],
      ),
      TargetFocus(
        keyTarget: _model.currentItemKey,
        identify: 3,
        contents: [
          ContentTarget(child: HomeTutorialStep3()),
        ],
      ),
    ], clickTarget: (target) {
      if(target.identify == 1) {
        BuriedPointUtils.instance.gtGuide(1, "您的宠物会在这里孵化！");
      }
      if (target.identify == 2) {
        onChangePage(PAGE_MAIN_LINE);
        BuriedPointUtils.instance.gtGuide(2, "可以玩二种不同的游戏");
      }
      if (target.identify == 3) {
        PageConfig.instance.startNormalGamePage(_model.context);
        BuriedPointUtils.instance.gtGuide(3, "现在就加入游戏吧！");
      }
    }, finish: () async {
      umengEvent(name: 'home_tutorial_complete');
      sp.putBool(SharedPreferencesKeys.homeTutorial, true);

      _model.adMobModel.logic.updateAllowBannerStatus(true);

      completer.complete(true);
    })
      ..show();

    return completer.future;
  }

  Future<bool> showStoryTutorial({bool test = false}) async {
    var completer = Completer<bool>();

    var sp = await SpUtil.instance;
    if (!test) {
      var storyTutorial = sp.getBool(SharedPreferencesKeys.storyTutorial) ?? false;
      var customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
      if (storyTutorial || customsPass <= 8 || !isRelease) {
        await _model.homePetModel.logic.showPetBroken();

        umengEvent(name: 'show_story_tutorial');
        return false;
      }
    }

    //显示教程的时候 先强制切到主线页面
    onChangePage(PAGE_MAIN_LINE);

    //要指哪一个story
    int targetIndex = 0;

    //先滑到指定位置
    _model.storyListModel.scrollToIndex(targetIndex);

    var title = await TranslationHelper.translationTitle(_model.context, gameStoryList[targetIndex].title);

    var key = GlobalKey();
    TutorialCoachMark(_model.context, key: key, opacityShadow: 0.76, paddingFocus: 0, targets: [
      TargetFocus(
        keyTarget: null,
        targetPosition: TargetPosition(Size.zero, Offset.zero),
        contents: [
          ContentTarget(
            child: OpenScrollTutorial(
              targetKey: _model.storyTabKey,
              onNext: () {
                TutorialCoachMarkWidgetState state = key.currentState;
                state.loadNext();
              },
              title: title,
              gameProfileBean: _model.storyListModel.getScheduleAnimation(targetIndex),
            ),
          ),
        ],
      ),
      TargetFocus(
        keyTarget: _model.storyTabKey,
        identify: 2,
        fullScreenTap: true,
        contents: [
          ContentTarget(child: StoryTutorialStep2()),
        ],
      ),
      TargetFocus(
        keyTarget: _model.currentStoryKey,
        identify: 3,
        fullScreenTap: true,
        shape: ShapeLightFocus.RRect,
        radius: 20.w,
        contents: [
          ContentTarget(child: StoryTutorialStep3()),
        ],
      ),
    ], clickTarget: (target) async {
      // if(target.identify == 1) onChangePage(PAGE_MAIN_LINE);
      if (target.identify == 2) {
        onChangePage(PAGE_STORY);
      }
      if (target.identify == 3) {
        var gameStart = await TranslationHelper.translationTitle(_model.context, gameStoryList[0].startTitle);
        showTransitionAnim(_model.context, [gameStart], () {
          PageConfig.instance.startGamePage(_model.context, selectLevel: 0, gameMode: storyMode);
        });
      }
    }, finish: () async {
      umengEvent(name: 'story_tutorial_complete');
      sp.putBool(SharedPreferencesKeys.storyTutorial, true);

      completer.complete(true);
    })
      ..show();

    return completer.future;
  }

  void onLockStory(){
    if(!_model.showTabStoryTip){
      _model.showTabStoryTip = true;
      _model.refresh();
    }

    _model.tabDetectiveTipController?.reset();
    _model.tabStoryTipController?.forward();

    _delayCancelTip();
  }

  void onLockDetective() {
    if (!_model.showTabDetectiveTip) {
      _model.showTabDetectiveTip = true;
      _model.refresh();
    }

    _model.tabStoryTipController?.reset();
    _model.tabDetectiveTipController?.forward();

    _delayCancelTip();
  }

  void hideTabStoryTip() {
    _model.showTabStoryTip = false;
    _model.refresh();
  }

  void hideTabDetectiveTip() {
    _model.showTabDetectiveTip = false;
    _model.refresh();
  }

  void _delayCancelTip() {
    _tabTipTimer?.cancel();
    _tabTipTimer = Timer(const Duration(seconds: 3), () {
      _model.tabStoryTipController?.reverse();
      _model.tabDetectiveTipController?.reverse();
    });
  }

  void playWave() {
    _model.petDuckAnimController?.playWave();
  }

  void dispose() {
    _streamSubscription?.cancel();
    _streamSubscription = null;
    _tabTipTimer?.cancel();
  }
}
