import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_game.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/pet_rewared_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/story_draw_impl.dart';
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
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/utils/tflite_utils.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'dart:ui' as ui;

abstract class BaseDrawGame extends BaseGame implements PaintBoardListener {
  TfliteUtils tfliteUtils;

  PaintBoardModel paintBoardModel;

  GameDrawAnswerModel gameDrawAnswerModel;

  GameTestModeModel gameTestModeModel;

  MultipleAnswerModel multipleAnswerModel;

  ///记录使用提示的次数
  int hintRecordCount = 0;

  GameProfileBean get gameProfile => baseBean as GameProfileBean;

  static BaseDrawGame createFactory(int gameMode) {
    switch (gameMode) {
      case normalMode:
        return BaseNormalDraw();
        break;
      case storyMode:
        return BaseStoryDraw();
        break;
      case petRewardedLevelMode:
        return BasePetRewardedDraw();
        break;
      default:
        return BaseNormalDraw();
    }
  }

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

    gameLevelTitleModel.cancelErrorAnswerTimer();
    gameDrawTipModel.cancelNoOperationTimer();
    gameDrawTipModel.addStrokeNum();

    ui.Image image = await paintBoardModel.getDetectImage();

    gameTestModeModel.testDetectImage(image);

    int resultCount = gameProfile.tfResultCount > remoteConfigModel.recognitionNumber
        ? gameProfile.tfResultCount
        : remoteConfigModel.recognitionNumber;

    var recognitions = await tfliteUtils?.detectImage(image, paintIndex, resultCount, gameProfile.tfThreshold);
    recognitions = await GameHelper.specialLevel(recognitions, gameProfile, paintIndex, image, tfliteUtils);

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
    bool isContains = GameHelper.isContainsAnswer(result, gameProfile.answer);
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
    gameDrawTipModel.drawTipStatus = DrawTipStatus.noTip;
  }

  @override
  void loadGameResources() {
    gameLevelTitleModel.initTitleData();
    gameDrawTipModel.initStrokeNum();

    //设置画笔颜色
    paintBoardModel.color = gameProfile.drawColor;
    model.refresh();

    gameDrawTipModel.noOperationShake(onNext: () {
      gameLevelTitleModel.showLookNewPetTip();

      gameStatus = GameStatus.error;
      model.refresh();
    });

    //加载范围框
    gameDrawAnswerModel.loadRangeBoxImage(gameProfile, context);
    gameDrawAnswerModel.loadTitleExplain(gameProfile, context);

    //事件
    FlutterUmplus.startLevel("${umentTag}");

    gameLikeModel.hasLike(umentTag);
  }

  void answerCorrectLocationError() {
    umengEvent(name: "answer_correct_but_range_error", label: umentTag);
    gameLevelTitleModel.answerCorrectRangeError();
    if (!Provider.of<GlobalModel>(context, listen: false).isNotQuietCartoon) {
      gameDrawTipModel.showDrawTip(DrawTipStatus.correctButLocationWrong);
    }
    gameStatus = GameStatus.error;
  }

  void answerError(List result, List allResult) {
    gameLevelTitleModel.answerError(result, allResult, model);
    if (!Provider.of<GlobalModel>(context, listen: false).isNotQuietCartoon) {
      gameDrawTipModel.showDrawTip(DrawTipStatus.wrong);
    }
    gameStatus = GameStatus.error;
  }

  DateTime _lassPressedAt;

  ///使用提示
  @override
  Future<bool> usingTips() async {
    gameDrawTipModel.cancelNoOperationTimer();

    //关卡等于0，此时不需要提示
    if ((level == 0 && gameMode == normalMode)) {
      return false;
    }

    //防抖功能，防止用户快速点击
    if (_lassPressedAt != null && DateTime.now().difference(_lassPressedAt) < Duration(milliseconds: 500)) {
      return false;
    }
    _lassPressedAt = DateTime.now();

    //能否使用提示，当提示还剩一次时显示跳过。跳过不需要扣除道具。
    var isSkip;
    if (hintCount == 1) {
      isSkip = true;
      FlutterUmplus.use(UmengFlag.skipItem, 1, 0);
    } else {
      String method;
      if (hintCount == 3) {
        method = '第一次提示';
      } else if (hintCount == 2) {
        method = '第二次提示';
      }
      isSkip = Provider.of<PlayerModel>(context, listen: false).logic.useLight(1, method: method);

      if (isSkip && hintCount == 3) {
        FlutterUmplus.use(UmengFlag.showRangeItem, 1, 1);
        saveHintRecord(2);
      } else if (isSkip && hintCount == 2) {
        FlutterUmplus.use(UmengFlag.showAnswerItem, 1, 1);
        saveHintRecord(1);
      }
    }

    if (isSkip) {
      //表示可以使用tip提示
      hintSuccess();
      return true;
    } else {
      var bool = await checkSignInToday();
      var sp = await SpUtil.instance;
      var isShow = sp.getBool(SharedPreferencesKeys.isShowSignIn) ?? false;
      if (bool && remoteConfigModel.tipToSignInPage && !isShow) {
        PageConfig.instance.startSignInPage(context);
        sp.putBool(SharedPreferencesKeys.isShowSignIn, true);
      } else {
        //是否成功看完激励广告。
        var isReward = await showPromptDialog(context, gameMode);
        if (isReward) {
          if (hintCount == 3) {
            FlutterUmplus.use(UmengFlag.rewardRangeItem, 1, 0);
          } else if (hintCount == 2) {
            FlutterUmplus.use(UmengFlag.rewardAnswerItem, 1, 0);
          }
          hintSuccess();
          return true;
        }
      }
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
  }

  void skipSuccess() {}

  void saveHintRecord(int hintRecord) {}

  void clear() {
    umengEvent(name: "game_Clear", label: "$level");
    gameDrawTipModel.cancelNoOperationTimer();
    gameDrawTipModel.initStrokeNum();
    gameLevelTitleModel.initTitleData();
    gameStatus = GameStatus.normal;
    clearPaintBoard();
    model.refresh();
  }

  bool checkRange(RectScope rectScope) {
    RectScope offsetRect = conversionRect(rectScope);
    var checkRange = GameHelper.checkRange(offsetRect, paintBoardModel.centerOffset);
    return checkRange;
  }

  RectScope conversionRect(RectScope rectScope) {
    var gameSize = GameModel.gameEffectKey.currentContext.size;
    var conversionRect = GameHelper.conversionRect(rectScope, gameSize);
    var offsetRect =
        GameHelper.globalKeyOffsetRect(GameModel.gameEffectKey, gameDrawAnswerModel.paintKey, conversionRect);
    return offsetRect;
  }
}
