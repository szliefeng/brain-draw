import 'dart:async';
import 'dart:ui' as ui;

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/answer_area_tip_dialog/answer_area_tip_dialog.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/dialog/share_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/base_game_interface.dart';
import 'package:bestBrain/model/provider/game_model/base_normal_draw.dart';
import 'package:bestBrain/model/provider/game_model/common_level_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_like_model.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/multiple_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/normal_level_model.dart';
import 'package:bestBrain/model/provider/game_model/story_level_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/tflite_utils.dart';

import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:tuple/tuple.dart';

import 'game_pet_rewared_level_model.dart';

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  GameDrawTipModel gameDrawTipModel;

  GameDrawAnswerModel gameDrawAnswerModel;

  RemoteConfigModel remoteConfigModel;

  GameTestModeModel gameTestModeModel;

  GameLevelTitleModel gameLevelTitleModel;

  GameTimingModeModel gameTimingModeModel;

  GameLikeModel gameLikeModel;

  PetModel petModel;

  LockModeModel lockModeModel;

  PetRewardedLevelModel petRewardedLevelModel;

  ///关卡
  int _customsPass = 0;

  ///提示次数。
  int hintCount;

  ///记录使用提示的次数
  int hintRecordCount = 0;

  GameProfileBean _gameProfile;

  String umentTag = "";

  GameStatus _gameStatus = GameStatus.normal;

  final GlobalKey gameEffectKey = GlobalKey();

  Timer timer;

  BuildContext context;

  ///当前游戏模式
  int _gameMode = normalMode; //现在在玩的游戏模式
  int _startGameMode = normalMode; //开始游戏时的模式

  NormalLevelModel normalLevelModel;

  CommonLevelModel _commonLevelModel;

  StoryLevelModel storyLevelModel;

  MultipleAnswerModel multipleAnswerModel;

  GamePetRewardedLevelModel gamePetRewardedLevelModel;

  //是否是 没玩过的关卡
  bool isNewLevel = false;

  ///是否继续玩 0表示是，1表示不是
  int isContinue = 1;

  bool isFailEvent = false;

  BaseDrawGame baseDraw;

  GameModel(this.context, {int selectLevel, int gameMode, int startGameMode}) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    this.gameDrawTipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    this.gameDrawAnswerModel = Provider.of<GameDrawAnswerModel>(context, listen: false);
    this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);
    this.gameTestModeModel = Provider.of<GameTestModeModel>(context, listen: false);
    this.gameLevelTitleModel = Provider.of<GameLevelTitleModel>(context, listen: false);
    this.gameTimingModeModel = Provider.of<GameTimingModeModel>(context, listen: false)..setGameModel(this);
    this.petModel = Provider.of<PetModel>(context, listen: false);
    this.lockModeModel = Provider.of<LockModeModel>(context, listen: false);
    this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
    this.gameLikeModel = Provider.of<GameLikeModel>(context, listen: false);

    _loadTflite();

    normalLevelModel = NormalLevelModel(this);
    _commonLevelModel = CommonLevelModel(this);
    storyLevelModel = StoryLevelModel(this);
    multipleAnswerModel = MultipleAnswerModel(this);
    gamePetRewardedLevelModel = GamePetRewardedLevelModel(this);

    _gameMode = gameMode;
    _startGameMode = startGameMode;

    baseDraw = BaseDrawGame.createFactory(gameMode);
    baseDraw..initContext(context)..setGameModel(this)..startGame(selectLevel)..loadGameResources();

    // loadGameProfile(level: selectLevel);
  }

  void _loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  ///加载当前关卡配置文件
  Future loadGameProfile({int level, int mode}) async {
    if (mode != null) {
      _gameMode = mode;
      _startGameMode = mode;
    }
    if (_startGameMode == normalMode) {
      var sp = await SpUtil.instance;
      var custom = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

      ///普通模式
      if (level != null) {
        _customsPass = level;
        if (_customsPass == custom) {
          hintCount = await GameHelper.getLightBulbCount();
        } else {
          hintCount = hintCountConfig;
        }
      } else {
        _customsPass++;
        hintCount = await GameHelper.getLightBulbCount();
      }

      //是否是没玩过的关卡
      isNewLevel = _customsPass >= custom;
      if(hintCount != hintCountConfig) {
        isContinue = 0;
      } else {
        isContinue = 1;
      }

      _gameMode = normalMode;
      // _gameProfile = RandomLevelList.getInstance().getGameProfileBean(_customsPass, remoteConfigModel);
      _gameProfile = gameNormalList[_customsPass];
      umentTag = _gameProfile.umentTag;

      Future.delayed(Duration.zero, () {
        _commonLevelModel.loadGameProfile();
        normalLevelModel.loadGameProfile();
      });
    } else if (_startGameMode == storyMode) {
      ///故事模式
      if (level != null) {
        ///表示刚进入
        _customsPass = level;
        storyLevelModel.storyProvider = StoryDbProvider();
        storyLevelModel.gameStory = gameStoryList[_customsPass];
        hintCount = hintCountConfig;

        var storyDb = await storyLevelModel.storyProvider.queryStory(storyLevelModel.gameStory.title);
        if (storyDb != null) {
          storyLevelModel.storySchedule = storyDb.schedule;
          hintCount = storyDb.lightBulbNum;
        }
        _gameProfile = storyLevelModel.gameStory.profileList[storyLevelModel.storySchedule];
      } else {
        ///表示下一个阶段
        hintCount = hintCountConfig;
        _gameProfile = storyLevelModel.gameStory.profileList[storyLevelModel.storySchedule];
      }
      umentTag = _gameProfile.umentTag;

      //是否是没玩过的关卡
      var sp = await SpUtil.instance;
      var maximum = sp.getInt('maximum_${storyLevelModel.gameStory.title}') ?? 0;
      isNewLevel = storyLevelModel.storySchedule >= maximum;

      if(hintCount != hintCountConfig) {
        isContinue = 0;
      } else {
        isContinue = 1;
      }

      Future.delayed(Duration.zero, () {
        _commonLevelModel.loadGameProfile();
        storyLevelModel.loadGameProfile();
      });
    } else if (_startGameMode == petRewardedLevelMode) {
      _customsPass = level;
      hintCount = hintCountConfig;

      gamePetRewardedLevelModel.petLevelBean = petRewardedList[_customsPass];
      _gameProfile = petRewardedList[_customsPass].profileBean;
      umentTag = _gameProfile.umentTag;

      Future.delayed(Duration.zero, () {
        _commonLevelModel.loadGameProfile();
        gamePetRewardedLevelModel.loadGameProfile();
      });
    }
  }

  Future resetGameBean() async {
    await RandomLevelList.getInstance().addRecord(false, true);
    _gameProfile = RandomLevelList.getInstance().getGameProfileBean(_customsPass, remoteConfigModel);
    umentTag = _gameProfile.umentTag;
    paintBoardModel.clear();

    Future.delayed(Duration.zero, () {
      _commonLevelModel.loadGameProfile();
      normalLevelModel.loadGameProfile();
    });

  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    // if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;
    //
    // gameLevelTitleModel.cancelErrorAnswerTimer();
    // gameDrawTipModel.cancelNoOperationTimer();
    // gameDrawTipModel.addStrokeNum();
    //
    // ui.Image image = await paintBoardModel.getDetectImage();
    //
    // gameTestModeModel.testDetectImage(image);
    //
    // int resultCount = _gameProfile.tfResultCount > remoteConfigModel.recognitionNumber ? _gameProfile.tfResultCount : remoteConfigModel.recognitionNumber;
    //
    // var recognitions = await _tfliteUtils?.detectImage(image, paintIndex, resultCount, _gameProfile.tfThreshold);
    // recognitions = await GameHelper.specialLevel(recognitions, _gameProfile, paintIndex, image, _tfliteUtils);
    //
    // image.dispose();
    //
    // if (recognitions.item1 != null) {
    //   _checkResult(recognitions);
    // }
    baseDraw.onDetectImage(paintIndex);
  }

  ///检查结果
  void _checkResult(Tuple2<List, List> recognitions) async {
    gameTestModeModel.testCheckResult(context, _gameProfile, recognitions.item1);

    List list = recognitions.item1.map((result) => result['label']).toList().cast();
    debugPrint("list --> $list");

    _showResult(list, recognitions.item2);
  }

  bool checkRange(RectScope rectScope){
    RectScope offsetRect = conversionRect(rectScope);
    var checkRange = GameHelper.checkRange(offsetRect, paintBoardModel.centerOffset);
    return checkRange;
  }

  RectScope conversionRect(RectScope rectScope) {
    var gameSize = gameEffectKey.currentContext.size;
    var conversionRect = GameHelper.conversionRect(rectScope, gameSize);
    var offsetRect = GameHelper.globalKeyOffsetRect(gameEffectKey, gameDrawAnswerModel.paintKey, conversionRect);
    return offsetRect;
  }

  ///显示识别后的结果
  void _showResult(List result, List allResult) async {
    bool isContains = GameHelper.isContainsAnswer(result, _gameProfile.answer);
    isContains = multipleAnswerModel.checkMultipleAnswer(isContains, result);

    if (TEST_DETECT) {
      gameTestModeModel.testShowResult(isContains);
    } else {
      if (isContains) {
        var isRange = checkRange(_gameProfile.rectScope);
        //多答案不检查范围
        if(multipleAnswerModel.multipleAnswer != null){
          isRange = true;
        }
        if (_gameProfile.isScopeDetection && !isRange) {
          _commonLevelModel.answerCorrectLocationError();
        } else {
          // //表示答案正确
          // successLevelDotEvent();
          // if (_gameMode == storyMode) {
          //   //故事模式并且进度没有满
          //   storyLevelModel.answerCorrect();
          // } else if(_gameMode == normalMode) {
          //   normalLevelModel.answerCorrect();
          // } else if(_gameMode == petRewardedLevelMode) {
          //   gamePetRewardedLevelModel.answerCorrect();
          // }
          baseDraw.answerCorrect();
        }
      } else {
        _commonLevelModel.answerError(result, allResult);
      }
    }
  }

  ///清除画板
  void clearPaintBoard() {
    paintBoardModel.clear();
    gameDrawTipModel.drawTipStatus = DrawTipStatus.noTip;
  }

  ///底部清除按钮
  void onBottomClear(BuildContext context, FlareControls controls) {
    FeedbackUtil.click();
    if (_gameMode == normalMode || _gameMode == storyMode || _gameMode == petRewardedLevelMode) {
      _commonLevelModel.bottomClear(context, controls);
    }
  }

  void onShare(BuildContext context) {
    FeedbackUtil.click();
    gameDrawTipModel.cancelNoOperationTimer();
    showShareDialog(context, gameProfileBean: _gameProfile, umentTag: umentTag);
  }

  ///返回按钮
  void onTopBack() {
    umengEvent(name: "game_back");
    FeedbackUtil.click();

    if (_gameMode == normalMode || _gameMode == storyMode || _gameMode == petRewardedLevelMode) {
      if (normalLevelModel.isShowTutorial) {
        return;
      }
      failLevelDotEvent();
    }
  }

  DateTime _lassPressedAt;

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    return baseDraw.usingTips(context);
    // gameDrawTipModel.cancelNoOperationTimer();
    //
    // //关卡等于0，此时不需要提示
    // if ((_customsPass == 0 && _gameMode == normalMode)) {
    //   return false;
    // }
    //
    // //防抖功能，防止用户快速点击
    // if (_lassPressedAt != null && DateTime.now().difference(_lassPressedAt) < Duration(milliseconds: 500)) {
    //   return false;
    // }
    // _lassPressedAt = DateTime.now();
    //
    // //能否使用提示，当提示还剩一次时显示跳过。跳过不需要扣除道具。
    // var isSkip;
    // if (hintCount == 1) {
    //   isSkip = true;
    //   FlutterUmplus.use(UmengFlag.skipItem, 1, 0);
    // } else {
    //   String method;
    //   if (hintCount == 3) {
    //     method = '第一次提示';
    //   } else if (hintCount == 2) {
    //     method = '第二次提示';
    //   }
    //   isSkip = Provider.of<PlayerModel>(context, listen: false).logic.useLight(1, method: method);
    //
    //   if (isSkip && hintCount == 3) {
    //     FlutterUmplus.use(UmengFlag.showRangeItem, 1, 1);
    //
    //     if (_gameMode == normalMode) {
    //       GameHelper.saveLightBulbCount(2, customsPass: _customsPass);
    //     } else if (_gameMode == storyMode) {
    //       storyLevelModel.storyProvider.addMaterial(storyLevelModel.gameStory.title, storyLevelModel.storySchedule, 2);
    //     }
    //   } else if (isSkip && hintCount == 2) {
    //     FlutterUmplus.use(UmengFlag.showAnswerItem, 1, 1);
    //
    //     if (_gameMode == normalMode) {
    //       GameHelper.saveLightBulbCount(1, customsPass: _customsPass);
    //     } else if (_gameMode == storyMode) {
    //       storyLevelModel.storyProvider.addMaterial(storyLevelModel.gameStory.title, storyLevelModel.storySchedule, 1);
    //     }
    //   }
    // }
    //
    // if (isSkip) {
    //   //表示可以使用tip提示
    //   _recordHintCount();
    //   return hintSuccess();
    // } else {
    //   var bool = await checkSignInToday();
    //   var sp = await SpUtil.instance;
    //   var isShow = sp.getBool(SharedPreferencesKeys.isShowSignIn) ?? false;
    //   if (bool && remoteConfigModel.tipToSignInPage && !isShow) {
    //     PageConfig.instance.startSignInPage(context);
    //     sp.putBool(SharedPreferencesKeys.isShowSignIn, true);
    //   } else {
    //     //是否成功看完激励广告。
    //     var isReward = await showPromptDialog(context, _gameMode);
    //     if (isReward) {
    //       if (hintCount == 3) {
    //         FlutterUmplus.use(UmengFlag.rewardRangeItem, 1, 0);
    //       } else if (hintCount == 2) {
    //         FlutterUmplus.use(UmengFlag.rewardAnswerItem, 1, 0);
    //       }
    //       return hintSuccess();
    //     }
    //   }
    // }
    //
    // return false;
  }

  /// 提示答案
  bool hintSuccess() {
    hintCount--;
    umengEvent(name: "game_using_tips_v4", label: "${_customsPass + 1}_${umentTag}_${3 - hintCount}");

    if (_gameMode == normalMode || _gameMode == storyMode || _gameMode == petRewardedLevelMode) {
      _commonLevelModel.hintSuccess();
    }

    if (hintCount == 0) {
      if (_gameMode == storyMode) {
        //故事模式
        storyLevelModel.skipSuccess();
      } else if (_gameMode == normalMode) {
        normalLevelModel.skipSuccess();
      } else if(_gameMode == petRewardedLevelMode) {
        gamePetRewardedLevelModel.skipSuccess();
      }
    }
    return true;
  }

  void _recordHintCount(){
    if(hintCount != 1){
      hintRecordCount++;
      refresh();
    }
  }

  ///关卡失败时进行关卡统计
  void failLevelDotEvent() {
    if (!baseDraw.isCorrect) {
      isFailEvent = true;
      FlutterUmplus.failLevel(umentTag);
      BuriedPointUtils.instance.gtEndPlay("失败", _gameMode, isContinue, _customsPass);
      analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success' : 'fail'});
    }
    remoteConfigModel.cancel();
  }

  ///关卡成功时进行关卡统计
  void successLevelDotEvent() {
    isFailEvent = false;
    FlutterUmplus.finishLevel(umentTag);
    StatisticalOneDayUtils.instance.addPassLevelCount();
    gameTimingModeModel.cancelHideLevelTitleTimer(true);
    remoteConfigModel.cancel();
  }

  ///引导时改变当前状态
  void changeTutorial(bool b) {
    paintBoardModel.lock = b;
    normalLevelModel.isShowTutorial = b;
    notifyListeners();
  }

  ///下一个关卡
  void nextLevel({bool ad = false}) async {
    // //只有点击下一关按钮的时候 才考虑插屏
    // if (ad) await showInterstitial(context, '内容_游戏下一关');
    //
    // if (_startGameMode == normalMode) {
    //   await normalLevelModel.nextLevel();
    // } else if (_startGameMode == storyMode) {
    //   await storyLevelModel.nextLevel();
    // } else if(_startGameMode == petRewardedLevelMode) {
    //   gamePetRewardedLevelModel.nextLevel();
    // }
    baseDraw.nextLevel();
  }

  void onAnswerTip() {
    umengEvent(name: 'game_answer_tip', map: {'level': umentTag});
    gameLevelTitleModel.showAreaTips();
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    timer?.cancel();
    normalLevelModel?.dispose();
    _commonLevelModel?.dispose();
    multipleAnswerModel?.dispose();
    storyLevelModel?.dispose();
    gamePetRewardedLevelModel?.dispose();
    if(!isFailEvent) {
      FlutterUmplus.failLevel(umentTag);
      BuriedPointUtils.instance.gtEndPlay("失败", _gameMode, isContinue, _customsPass);
      analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success' : 'fail'});
    }
    super.dispose();
  }

  ///游戏状态是否成功
  // bool get isGameStatusCorrect => _gameStatus == GameStatus.correct;

  int get customsPass => baseDraw.level;

  GameProfileBean get gameProfile => baseDraw.gameProfile;

  // GameStatus get gameStatus => _gameStatus;

  set gameStatus(GameStatus status) {
    this._gameStatus = status;

    if (status == GameStatus.correct) FeedbackUtil.onceVibration();

    notifyListeners();
  }

  String get lightAnimationName => GameHelper.lightAnimationName(hintCount, _gameMode);

  int get gameMode => _gameMode;

  int get startGameMode => _startGameMode;
}
