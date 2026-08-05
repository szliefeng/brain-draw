import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameLevelTitleModel extends ChangeNotifier {
  BuildContext context;

late   GlobalModel globalModel;

  List<RichTextData> currentTipText = [];

  ///是否显示宠物话术
  bool showPetTip = false;

  ///是否隐藏标题
  bool hideLevelTitle = false;

  ///是否显示Area提示
  bool showAreaTip = false;

  ///宠物提示倒计时
late   Timer _petTipTimer;

  ///标题倒计时
late   Timer _hideLevelTitleTimer;

  ///标题
  String levelTitle = "";

  ///过关时显示的标题
  String endTitle = '';

  bool showUpgradeSceneTip = false;

late   Timer _upgradeSceneTipTimer;

late   String _umengTag;

  GameLevelTitleModel(this.context){
    globalModel = Provider.of<GlobalModel>(context, listen: false);
  }

  void showPetTipText(List<RichTextData> text, {int time = 2, VoidCallback? onEnd}) {
    showPetTip = true;
    showAreaTip = false;
    showUpgradeSceneTip = false;

    currentTipText.clear();
    currentTipText = text.toList();

    notifyListeners();
    _delayHideLevelTip(time: time, onEnd: onEnd);
  }

  void showModeTip(int gameMode) {
    if (gameMode == eraseMode) {
      Future.delayed(Duration(seconds: 1), () {
        showPetTipText([RichTextData(S.of(context).removeSomeOfTheSparkle)]);
      });
    }
  }

  ///答案正确范围错误
  void answerCorrectRangeError() {
    showPetTipText([RichTextData(S.of(context).correctButWrongLocation)]);
  }

  ///答案错误
  void answerError(List result, List allResult, GameModel gameModel) async {
    var text;
    if (result.isEmpty) {
      text = S.of(context).HowIsThatPossible;
    } else {
      text = GameHelper.getErrorHitText(result, allResult, gameModel, gameModel.baseGame.gameHelpModel, context);
    }
    showPetTipText([RichTextData(text)]);
  }

  Future showSpeak() async{
    umengEvent(name: "click_pet_speak", label: 'game_page');

    final petModel = Provider.of<PetModel>(context, listen: false);
    await petModel.logic.changeSpeak();
    showPetTipText([RichTextData(petModel.speak.first.text)]);
  }

  void showAreaTips() {
    if (showAreaTip) return;

    showPetTip = false;
    _petTipTimer?.cancel();
    showAreaTip = true;
    notifyListeners();
  }

  void hideAreaTips() {
    showAreaTip = false;
    notifyListeners();
  }

  void showLookNewPetTip() {
    Future.delayed(Duration(milliseconds: 500), () {
      showPetTipText([RichTextData(S.of(context).goToLookNewPet)], time: 4);
    });
  }

  void showSwitchLevel() {
    showPetTipText([RichTextData(S.of(context).timeOutChangeNewLevel)]);
  }

  void showTimingTip() {
    showPetTipText([RichTextData(S.of(context).thisIsALimitedTimeLevel)]);
  }

  void _delayHideLevelTip({int time = 2, VoidCallback? onEnd}) {
    _petTipTimer?.cancel();
    _petTipTimer = Timer(Duration(seconds: time), () {
      onEnd?.call();
      showPetTip = false;
      notifyListeners();
    });
  }

  void hidePetTip() {
    showPetTip = false;
    notifyListeners();
  }

  ///重置[hideLevelTitle] 为false
  void resetHideLevelTitle({bool isRefresh = false}) {
    hideLevelTitle = false;
    _hideLevelTitleTimer?.cancel();
    if (isRefresh) {
      notifyListeners();
    }

    /// 关掉8s自动隐藏标题
    // var countTimer = delayHideLevelTime;
    //
    // //8s后隐藏
    // _hideLevelTitleTimer = Timer.periodic(Duration(seconds: 1), (timer) {
    //   countTimer -= 1;
    //   if (countTimer == 0) {
    //     hideLevelTitle = true;
    //     countTimer = null;
    //     timer?.cancel();
    //     notifyListeners();
    //   }
    // });
  }

  Future loadLevelTitle(String umentTag) async {
    _umengTag = umentTag;
    levelTitle = await TranslationHelper.translationTitle(context, umentTag);
    endTitle = '';

    globalModel.logic.addChangeLanguageListener(changeLanguageLevelTitleListener);
    globalModel.logic.removeChangeLanguageListener(changeLanguageEndTitleListener);

    notifyListeners();
  }

  Future loadEndTitle() async {
    endTitle = await TranslationHelper.translationEndTitle(context, _umengTag);

    globalModel.logic.addChangeLanguageListener(changeLanguageEndTitleListener);

    notifyListeners();
  }

  void clearLevelTitle() {
    levelTitle = "";

    globalModel.logic.removeChangeLanguageListener(changeLanguageLevelTitleListener);

    notifyListeners();
  }

  void changeLanguageLevelTitleListener()async{
    levelTitle = await TranslationHelper.translationTitle(context, _umengTag);
    notifyListeners();
  }

  void changeLanguageEndTitleListener() async {
    endTitle = await TranslationHelper.translationEndTitle(context, _umengTag);
    notifyListeners();
  }

  void showMoreThanAnswerTip() async {
    var spUtil = await SpUtil.instance;
    var count = spUtil.getInt(SharedPreferencesKeys.showMoreThanAnswerTip) ?? 0;
    if (count < 3) {
      showPetTipText([RichTextData(S.of(context).thereAreMultipleAnswersListOnlyOne)]);
      count++;
      spUtil.putInt(SharedPreferencesKeys.showMoreThanAnswerTip, count);
    }
  }

  void showUpgradeSceneTips({VoidCallback? onEnd}) {
    showPetTip = false;
    showAreaTip = false;
    showUpgradeSceneTip = true;

    notifyListeners();
    _upgradeSceneTipTimer?.cancel();
    _upgradeSceneTipTimer = Timer(Duration(seconds: 5), () {
      refuseUpgradeSceneTips(onEnd: onEnd);
    });
  }

  void refuseUpgradeSceneTips({VoidCallback? onEnd}) {
    _upgradeSceneTipTimer?.cancel();
    showUpgradeSceneTip = false;
    notifyListeners();

    Future.delayed(Duration(milliseconds: 1000), () {
      showPetTipText([RichTextData(S.of(context).im_back_after_upgrading)], time: 2);
      resetHideLevelTitle();
      Future.delayed(Duration(milliseconds: 3000), () {
        onEnd?.call();
      });
    });
  }

  void agreeUpgradeSceneTips() {
    PageConfig.instance.popToHomeShowUpgradeScene(context);
  }

  @override
  void dispose() {
    _petTipTimer?.cancel();
    _hideLevelTitleTimer?.cancel();
    _upgradeSceneTipTimer?.cancel();
    globalModel.logic.removeChangeLanguageListener(changeLanguageLevelTitleListener);
    globalModel.logic.removeChangeLanguageListener(changeLanguageEndTitleListener);
    super.dispose();
  }
}
