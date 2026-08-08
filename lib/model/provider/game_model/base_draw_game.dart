import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_game.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/multiple_answer_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/model/provider/game_model/paint_board_model.dart';
import 'package:bestBrain/utils/tflite_utils.dart';
import 'dart:ui' as ui;

abstract class BaseDrawGame extends BaseGame implements PaintBoardListener {
late   TfliteUtils tfliteUtils;

late   PaintBoardModel paintBoardModel;

late   GameDrawAnswerModel gameDrawAnswerModel;

late   GameTestModeModel gameTestModeModel;

late   MultipleAnswerModel multipleAnswerModel;

  GameProfileBean get gameProfile => baseBean as GameProfileBean;

  /// 安全获取游戏配置 bean；尚未加载完成时返回 null
  GameProfileBean? get gameProfileOrNull {
    final bean = baseBeanOrNull;
    return bean is GameProfileBean ? bean : null;
  }

  ///记录使用提示的次数
  int hintRecordCount = 0;

  @override
  void initContext(BuildContext context) {
    super.initContext(context);
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    this.gameDrawAnswerModel = Provider.of<GameDrawAnswerModel>(context, listen: false);
    this.gameTestModeModel = Provider.of<GameTestModeModel>(context, listen: false);

    _loadTflite();
  }

  setGameModel(GameModel model) {
    super.setGameModel(model);
    this.multipleAnswerModel = MultipleAnswerModel(model);
  }

  void _loadTflite() {
    tfliteUtils = TfliteUtils.instance;
  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    if (!(tfliteUtils?.isDetectAvailable ?? false)) return;

    gameLevelTitleModel.hidePetTip();
    gameHelpModel.cancelNoOperationTimer();
    gameHelpModel.addDetectNum();

    ui.Image image = await paintBoardModel.getDetectImage();

    gameTestModeModel.testDetectImage(image);

    int resultCount = gameProfile.tfResultCount > remoteConfigModel.recognitionNumber
        ? gameProfile.tfResultCount
        : remoteConfigModel.recognitionNumber;

    var recognitions = await tfliteUtils?.detectImage(image, paintIndex, resultCount, gameProfile.tfThreshold);
    recognitions = await GameHelper.detectDifficultLevel(recognitions!, gameProfile, paintIndex, image, tfliteUtils);

    image.dispose();

    if (recognitions.item1 != null) {
      gameTestModeModel.testCheckResult(context, gameProfile, recognitions.item1);

      List list = recognitions.item1.map((result) => result['label']).toList().cast();
      debugPrint('list --> ${list.toString()}');

      showResult(list, recognitions.item2);
    }
  }

  ///显示识别后的结果
  void showResult(List result, List allResult) {
    bool isContains = GameHelper.isContainsAnswer(result, gameProfile.answer!);
    isContains = multipleAnswerModel.checkMultipleAnswer(isContains, result);

    if (TEST_DETECT) {
      gameTestModeModel.testShowResult(isContains);
    } else {
      if (isContains) {
        var isRange = checkRange(gameProfile.rectScope);
        //多答案不检查范围
        if (multipleAnswerModel.multipleAnswer != null) {
          isRange = true;
        }
        if (gameProfile.isScopeDetection && !isRange) {
          answerCorrectLocationError();
        } else {
          successLevelDotEvent();
          answerCorrect();
        }
      } else {
        answerError(result, allResult);
      }
    }
  }

  ///清除画板
  void clearPaintBoard() {
    paintBoardModel.clear();
    gameHelpModel.drawTipStatus = DrawTipStatus.noTip;
  }

  @override
  void loadGameResources() {
    gameHelpModel.resetDetectNum();

    //设置画笔颜色
    paintBoardModel.color = gameProfile.drawColor;
    model.refresh();

    gameHelpModel.noOperationShake(onNext: () {
      gameStatus = GameStatus.error;
      model.refresh();
    });

    //加载范围框
    gameDrawAnswerModel.loadRangeBoxImage(gameProfile, context);
    gameLevelTitleModel.loadLevelTitle(umentTag);

    //事件
    umengStartLevel("${umentTag}");

    gameLikeModel.hasLike(umentTag);
  }

  void answerCorrectLocationError() {
    umengEvent(name: "answer_correct_but_range_error", label: umentTag);
    var isNotQuietCartoon = Provider.of<GlobalModel>(context, listen: false).isNotQuietCartoon;
    if (isNotQuietCartoon && !model.isPetLeaving) {
      gameLevelTitleModel.answerCorrectRangeError();
    } else {
      gameHelpModel.showDrawTip(DrawTipStatus.correctButLocationWrong);
    }
    gameStatus = GameStatus.error;
  }

  void answerError(List result, List allResult) {
    var isNotQuietCartoon = Provider.of<GlobalModel>(context, listen: false).isNotQuietCartoon;
    if (isNotQuietCartoon && !model.isPetLeaving) {
      gameLevelTitleModel.answerError(result, allResult, model);
    } else {
      gameHelpModel.showDrawTip(DrawTipStatus.wrong);
    }
    gameStatus = GameStatus.error;
  }

  DateTime? _lassPressedAt;

  ///使用提示
  @override
  Future<bool> usingTips() async {
    gameHelpModel.cancelNoOperationTimer();

    //关卡等于0，此时不需要提示
    if ((level == 0 && gameMode == normalMode)) {
      return false;
    }

    //防抖功能，防止用户快速点击
    if (_lassPressedAt != null && DateTime.now().difference(_lassPressedAt!) < Duration(milliseconds: 500)) {
      return false;
    }
    _lassPressedAt = DateTime.now();

    //能否使用提示，当提示还剩一次时显示跳过。跳过不需要扣除道具。
    var isSkip;
    if (hintCount == 1) {
      isSkip = true;
      umengUse(UmengFlag.skipItem, 1, 0);
    } else {
      String method = '';
      if (hintCount == 3) {
        method = '第一次提示';
      } else if (hintCount == 2) {
        method = '第二次提示';
      }
      isSkip = Provider.of<PlayerModel>(context, listen: false).logic.useLight(1, method: method);

      if (isSkip && hintCount == 3) {
        umengUse(UmengFlag.showRangeItem, 1, 1);
        hintRecordCount ++;
        saveHintRecord(2);
      } else if (isSkip && hintCount == 2) {
        umengUse(UmengFlag.showAnswerItem, 1, 1);
        hintRecordCount ++;
        saveHintRecord(1);
      }
    }

    if (isSkip) {
      hintSuccess();
      return true;
    } else {
      // var bool = await checkSignInToday();
      // var sp = await SpUtil.instance;
      // var isShow = sp.getBool(SharedPreferencesKeys.isShowSignIn) ?? false;
      // if (bool && remoteConfigModel.tipToSignInPage && !isShow) {
      //   PageConfig.instance.startSignInPage(context);
      //   sp.putBool(SharedPreferencesKeys.isShowSignIn, true);
      // } else {
        //是否成功看完激励广告。
        var isReward = await showPromptDialog(context, gameMode);
        if (isReward) {
          if (hintCount == 3) {
            umengUse(UmengFlag.rewardRangeItem, 1, 0);
          } else if (hintCount == 2) {
            umengUse(UmengFlag.rewardAnswerItem, 1, 0);
          }
          hintSuccess();
          return true;
        }
      // }
    }

    return false;
  }

  void hintSuccess() {
    hintCount--;
    umengEvent(name: "game_using_tips_v4", label: "${level + 1}_${umentTag}_${3 - hintCount}");

    ///去掉奖励label的显示
    remoteConfigModel.cancel();
    gameDrawAnswerModel.refresh();

    //提示成功后，状态不应该标注为错误，并且应该取消当前这次识别
    gameStatus = GameStatus.normal;
    paintBoardModel.cancelDetectImage();
    model.refresh();

    //提示机会已经用完，此时清除用户画板。
    if (hintCount == 0) {
      clearPaintBoard();
      //跳过下一关
      skipSuccess();
      successLevelDotEvent();
    }

    ///记录当前次数，需要提醒用户
    // if (hintCount == 1) {
    //   gameLevelTitleModel.showMoreThanAnswerTip();
    // }
  }

  void skipSuccess() {}

  void saveHintRecord(int hintRecord) {}

  void clear() {
    umengEvent(name: "game_Clear", label: "$level");
    gameHelpModel.cancelNoOperationTimer();
    gameHelpModel.resetDetectNum();
    gameLevelTitleModel.hidePetTip();
    gameStatus = GameStatus.normal;
    clearPaintBoard();
    model.refresh();
  }

  bool checkRange(RectScope rectScope) {
    RectScope offsetRect = conversionRect(rectScope);
    var checkRange = GameHelper.checkPointInScope(offsetRect, paintBoardModel.centerOffset);
    return checkRange;
  }

  RectScope conversionRect(RectScope rectScope) {
    var gameSize = GameModel.gameEffectKey.currentContext!.size;
    var conversionRect = GameHelper.conversionRect(rectScope, gameSize!);
    var offsetRect =
        GameHelper.standardPosition(GameModel.gameEffectKey, GameDrawAnswerModel.paintKey, conversionRect);
    return offsetRect;
  }
}
