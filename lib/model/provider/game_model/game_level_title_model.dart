import 'dart:async';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:quiver/async.dart';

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
  List<int> hideList = [24, 25, 26, 27, 28];

  int countTimer;

  CountdownTimer _hideLevelTitleTimer;

  GameLevelTitleModel(this.context);

  void showCartoonsDefaultDiscourse(GameModel model) async {
    if ((model.customsPass == 0 || model.customsPass == 14) &&
        !await AdjustHelper.onlyOnceSp("DefaultDiscourse_${model.customsPass}")) {
      currentTipText = S
          .of(context)
          .sometimesImRightAndSometimesImWrong;
      notifyListeners();

      AdjustHelper.setOnlyOnceSp("DefaultDiscourse_${model.customsPass}");
      _delayHideLevelTip();
    }
  }

  void initTitleData() {
    currentTipText = "";
    currentDetectAnswer = "";
    minErrorIndex = null;
    notifyListeners();
  }

  ///答案正确范围错误
  void answerCorrectRangeError() {
    ///表示答案正确范围错误
    currentTipText = S
        .of(context)
        .correctButWrongLocation;
    notifyListeners();

    _delayHideLevelTip();
  }

  ///答案错误
  void answerError(List result, List allResult, GameModel gameModel) async {
    if (result.isEmpty) {
      currentTipText = S
          .of(context)
          .HowIsThatPossible;
    } else {
      if (gameModel.remoteConfigModel.titleTipMode == 1) {
        //0.9.0版本
        currentDetectAnswer = await TranslationHelper.translationAnswer(context, result[0]);
      } else {
        currentTipText = GameHelper.getErrorHitText2(result, allResult, gameModel, this, context);
      }
    }
    notifyListeners();

    _delayHideLevelTip();
  }

  void _delayHideLevelTip() {
    _changeErrorAnswerTimer = Timer(Duration(seconds: 2), () {
      currentTipText = "";
      currentDetectAnswer = "";
      notifyListeners();
    });
  }

  ///显示超过多少的标签
  void showMoreThanLabel(int customsPass) async {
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
    }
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
  void resetHideLevelTitle(int level) {
    hideLevelTitle = false;
    _hideLevelTitleTimer?.cancel();

    if (hideList.contains(level + 1)) {
      countTimer = delayHideLevelTime;

      //3s后隐藏
      _hideLevelTitleTimer = CountdownTimer(Duration(seconds: delayHideLevelTime), Duration(seconds: 1));
      _hideLevelTitleTimer.listen((event) {
        countTimer -= 1;
        notifyListeners();
      }, onDone: () {
        hideLevelTitle = true;
        countTimer = null;
        notifyListeners();
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    cancelErrorAnswerTimer();
    cancelMoreThanTimer();
    cancelHideLevelTitleTimer();
  }
}
