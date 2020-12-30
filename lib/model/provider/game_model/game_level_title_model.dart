import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';

class GameLevelTitleModel extends ChangeNotifier {
  BuildContext context;

  String currentTipText = "";

  String currentDetectAnswer = "";

  dynamic minErrorIndex;

  Timer _changeErrorAnswerTimer;

  Timer _moreThanTimer;

  String moreThanLabel = "";

  ///是否隐藏标题
  bool hideLevelTitle = false;

  ///特定的关卡需要隐藏
  List<int> hideList = [];

  int countTimer;

  Timer _hideLevelTitleTimer;

  bool showAreaTip = false;

  GameLevelTitleModel(this.context);

  void initTitleData() {
    currentTipText = "";
    currentDetectAnswer = "";
    minErrorIndex = null;
    notifyListeners();
  }

  ///答案正确范围错误
  void answerCorrectRangeError() {
    showAreaTip = false;
    ///表示答案正确范围错误
    currentTipText = S.of(context).correctButWrongLocation;
    _clearPaintBoard();

    notifyListeners();

    _delayHideLevelTip();
  }

  ///清除画板
  void _clearPaintBoard(){
    var strokeNum = Provider.of<GameDrawTipModel>(context,listen: false).drawStrokeNum;
    if((strokeNum + 1) % 6 == 0){
      currentTipText = S.of(context).iDontUnderstandPleaseClearIt;
    }
  }

  ///答案错误
  void answerError(List result, List allResult, GameModel gameModel) async {
    showAreaTip = false;

    if (result.isEmpty) {
      currentTipText = S.of(context).HowIsThatPossible;
    } else {
      if (gameModel.remoteConfigModel.titleTipMode == 1) {
        //0.9.0版本
        currentDetectAnswer = await TranslationHelper.translationAnswer(context, result[0]);
      } else {
        currentTipText = GameHelper.getErrorHitText2(result, allResult, gameModel, this, context);
      }
    }
    _clearPaintBoard();
    notifyListeners();

    _delayHideLevelTip();
  }

  void showSpeak(){
    showAreaTip = false;

    umengEvent(name: "click_pet_speak", label: 'game_page');

    final petModel = Provider.of<PetModel>(context, listen: false);
    petModel.logic.changeSpeak();
    currentTipText = petModel.speak;
    notifyListeners();

    _delayHideLevelTip();
  }

  void showAreaTips() {
    if (showAreaTip) return;

    showAreaTip = true;
    currentTipText = "";
    currentDetectAnswer = "";
    _changeErrorAnswerTimer?.cancel();
    notifyListeners();
  }

  void hideAreaTips() {
    showAreaTip = false;
    notifyListeners();
  }

  void showLookNewPetTip(){
    showAreaTip = false;

    final petRewardedModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
    if(petRewardedModel.isGenerateNewPet) {
      currentTipText = S.of(context).goToLookNewPet;
      notifyListeners();
      _delayHideLevelTip();
      petRewardedModel.lookNewPet();
    }
  }

  void showSwitchLevel() {
    showAreaTip = false;

    currentTipText = '时间到,切换新的关卡';
    notifyListeners();
    _delayHideLevelTip();
  }

  void showTimingTip() {
    if (showAreaTip) return;

    showAreaTip = false;

    currentTipText = '这关是限时关卡';
    notifyListeners();
    _delayHideLevelTip();
  }

  void _delayHideLevelTip() {
    _changeErrorAnswerTimer?.cancel();
    _changeErrorAnswerTimer = Timer(Duration(seconds: 2), () {
      currentTipText = "";
      currentDetectAnswer = "";
      notifyListeners();
    });
  }

  ///显示超过多少的标签
  Future<bool> showMoreThanLabel(int customsPass) async {
    ///弹出超过多少比例的标签
    if (levelPlayerData.containsKey(customsPass + 1) &&
        !await AdjustHelper.onlyOnceSp("more_than_${customsPass + 1}")) {
      moreThanLabel = "${levelPlayerData[customsPass + 1]}%";
      _moreThanTimer = Timer(Duration(seconds: 3), () {
        moreThanLabel = "";
        notifyListeners();
      });
      AdjustHelper.setOnlyOnceSp("more_than_${customsPass + 1}");
      notifyListeners();
      return true;
    }
    return false;
  }

  void cancelErrorAnswerTimer() {
    _changeErrorAnswerTimer?.cancel();
  }

  void cancelMoreThanTimer() {
    _moreThanTimer?.cancel();
  }

  void cancelHideLevelTitleTimer() {
    _hideLevelTitleTimer?.cancel();
  }

  ///重置[hideLevelTitle] 为false
  void resetHideLevelTitle({bool isRefresh = false}){
    hideLevelTitle = false;
    _hideLevelTitleTimer?.cancel();
    if(isRefresh){
      notifyListeners();
    }

    // if (hideList.contains(level + 1)) {
      countTimer = delayHideLevelTime;

      //8s后隐藏
      _hideLevelTitleTimer = Timer.periodic(Duration(seconds: 1), (timer) {
        countTimer -= 1;
        notifyListeners();
        if (countTimer == 0) {
          hideLevelTitle = true;
          countTimer = null;
          _hideLevelTitleTimer?.cancel();
          notifyListeners();
        }
      });
    // }
  }

  @override
  void dispose() {
    super.dispose();
    cancelErrorAnswerTimer();
    cancelMoreThanTimer();
    cancelHideLevelTitleTimer();
  }
}
