import 'dart:async';
import 'dart:ui' as ui;

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/answer_area_tip_dialog/answer_area_tip_dialog.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/dialog/share_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/balls_level_model.dart';
import 'package:bestBrain/model/provider/game_model/common_level_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_pet_anim_controller.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/game_model/multiple_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/normal_level_model.dart';
import 'package:bestBrain/model/provider/game_model/story_level_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:bestBrain/widgets/pet_anim_controller.dart';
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

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  GameDrawTipModel gameDrawTipModel;

  GameDrawAnswerModel gameDrawAnswerModel;

  RemoteConfigModel remoteConfigModel;

  GameTestModeModel gameTestModeModel;

  GameLevelTitleModel gameLevelTitleModel;

  GameTimingModeModel gameTimingModeModel;

  PetModel petModel;

  LockModeModel lockModeModel;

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

  BallsLevelModel ballsLevelModel;

  MultipleAnswerModel multipleAnswerModel;

  GamePetAnimControllerModel petAnimControllerModel;

  //是否是 没玩过的关卡
  bool isNewLevel = false;

  GameModel(this.context, {int selectLevel, int gameMode, int startGameMode}) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    this.gameDrawTipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    this.gameDrawAnswerModel = Provider.of<GameDrawAnswerModel>(context, listen: false);
    this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);
    this.gameTestModeModel = Provider.of<GameTestModeModel>(context, listen: false);
    this.gameLevelTitleModel = Provider.of<GameLevelTitleModel>(context, listen: false);
    this.gameTimingModeModel = Provider.of<GameTimingModeModel>(context, listen: false);
    this.petModel = Provider.of<PetModel>(context, listen: false);
    this.lockModeModel = Provider.of<LockModeModel>(context, listen: false);

    _loadTflite();

    normalLevelModel = NormalLevelModel(this);
    _commonLevelModel = CommonLevelModel(this);
    storyLevelModel = StoryLevelModel(this);
    ballsLevelModel = BallsLevelModel(this);
    multipleAnswerModel = MultipleAnswerModel(this);
    petAnimControllerModel = GamePetAnimControllerModel()..controller = PetDuckAnimController(petModel);

    _gameMode = gameMode;
    _startGameMode = startGameMode;

    loadGameProfile(level: selectLevel);
  }

  void _loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  ///加载当前关卡配置文件
  Future loadGameProfile({int level}) async {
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

      var data = gameNormalList[_customsPass];

      if (data is GameBallsBean) {
        //球球
        _gameMode = ballsMode;
        _gameProfile = null;
        return _loadBalls(data);
      }

      _gameMode = normalMode;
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

      Future.delayed(Duration.zero, () {
        _commonLevelModel.loadGameProfile();
        storyLevelModel.loadGameProfile();
      });

      //是否是没玩过的关卡
      var sp = await SpUtil.instance;
      var maximum = sp.getInt('maximum_${storyLevelModel.gameStory.title}') ?? 0;
      isNewLevel = storyLevelModel.storySchedule >= maximum;
    } else if (_startGameMode == ballsMode) {
      var sp = await SpUtil.instance;
      var custom = sp.getInt(SharedPreferencesKeys.ballCustomsPass) ?? 0;

      ///普通模式
      if (level != null) {
        _customsPass = level;
      } else {
        _customsPass = custom;
      }

      //是否是没玩过的关卡
      isNewLevel = _customsPass >= custom;

      _loadBalls(gameBallList[_customsPass]);
    }
  }

  void _loadBalls(GameBallsBean data) {
    ballsLevelModel.gameBallsBean = data;
    umentTag = ballsLevelModel.gameBallsBean.levelId;

    hintCount = ballsCountConfig;
    notifyListeners();

    Future.delayed(Duration.zero, () {
      ballsLevelModel.loadGameProfile();
    });
  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    gameLevelTitleModel.cancelErrorAnswerTimer();
    gameDrawTipModel.cancelNoOperationTimer();
    gameDrawTipModel.addStrokeNum();

    ui.Image image = await paintBoardModel.getDetectImage();

    gameTestModeModel.testDetectImage(image);

    var recognitions = await _tfliteUtils?.detectImage(image, paintIndex, _gameProfile.tfResultCount, _gameProfile.tfThreshold);
    recognitions = await GameHelper.specialLevel(recognitions, _gameProfile, paintIndex, image, _tfliteUtils);

    image.dispose();

    if (recognitions.item1 != null) {
      _checkResult(recognitions);
    }
  }

  ///检查结果
  void _checkResult(Tuple2<List, List> recognitions) async {
    gameTestModeModel.testCheckResult(context, _gameProfile, recognitions.item1);

    List list = recognitions.item1.map((result) => result['label']).toList().cast();
    debugPrint("list --> $list");

    _showResult(list, recognitions.item2);
  }

  bool checkRange(RectScope rectScope){
    var gameSize = gameEffectKey.currentContext.size;
    var conversionRect = GameHelper.conversionRect(rectScope, gameSize);
    var offsetRect = GameHelper.globalKeyOffsetRect(gameEffectKey, gameDrawAnswerModel.paintKey, conversionRect);
    var checkRange = GameHelper.checkRange(offsetRect, paintBoardModel.centerOffset);
    return checkRange;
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
          //表示答案正确
          successLevelDotEvent();
          if (_gameMode == storyMode) {
            //故事模式并且进度没有满
            storyLevelModel.answerCorrect();
          } else {
            normalLevelModel.answerCorrect();
          }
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
    if (_gameMode == normalMode || _gameMode == storyMode) {
      _commonLevelModel.bottomClear(context, controls);
    } else if (_gameMode == ballsMode) {
      ballsLevelModel.bottomClear();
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

    if (_gameMode == normalMode || _gameMode == storyMode) {
      if (normalLevelModel.isShowTutorial) {
        return;
      }
      failLevelDotEvent();
    }
  }

  DateTime _lassPressedAt;

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    gameDrawTipModel.cancelNoOperationTimer();

    //关卡等于0，此时不需要提示
    if ((_customsPass == 0 && _gameMode == normalMode) || normalLevelModel.isShowTutorial) {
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
      isSkip = Provider.of<PlayerModel>(context, listen: false).logic.useLight(1);

      if (isSkip && hintCount == 3) {
        FlutterUmplus.use(UmengFlag.showRangeItem, 1, 1);

        if (_gameMode == normalMode) {
          GameHelper.saveLightBulbCount(2, customsPass: _customsPass);
        } else if (_gameMode == storyMode) {
          storyLevelModel.storyProvider.addMaterial(storyLevelModel.gameStory.title, storyLevelModel.storySchedule, 2);
        }
      } else if (isSkip && hintCount == 2) {
        FlutterUmplus.use(UmengFlag.showAnswerItem, 1, 1);

        if (_gameMode == normalMode) {
          GameHelper.saveLightBulbCount(1, customsPass: _customsPass);
        } else if (_gameMode == storyMode) {
          storyLevelModel.storyProvider.addMaterial(storyLevelModel.gameStory.title, storyLevelModel.storySchedule, 1);
        }
      }
    }

    if (isSkip) {
      //表示可以使用tip提示
      _recordHintCount();
      return hintSuccess();
    } else {
      var bool = await checkSignInToday();
      var sp = await SpUtil.instance;
      var isShow = sp.getBool(SharedPreferencesKeys.isShowSignIn) ?? false;
      if (bool && remoteConfigModel.tipToSignInPage && !isShow) {
        PageConfig.instance.startSignInPage(context);
        sp.putBool(SharedPreferencesKeys.isShowSignIn, true);
      } else {
        //是否成功看完激励广告。
        var isReward = await showPromptDialog(context, _gameMode);
        if (isReward) {
          if (hintCount == 3) {
            FlutterUmplus.use(UmengFlag.rewardRangeItem, 1, 0);
          } else if (hintCount == 2) {
            FlutterUmplus.use(UmengFlag.rewardAnswerItem, 1, 0);
          }
          return hintSuccess();
        }
      }
    }

    return false;
  }

  /// 提示答案
  bool hintSuccess() {
    hintCount--;
    umengEvent(name: "game_using_tips_v4", label: "${_customsPass + 1}_${umentTag}_${3 - hintCount}");

    if (_gameMode == normalMode || _gameMode == storyMode) {
      _commonLevelModel.hintSuccess();
    } else if (_gameMode == ballsMode) {
      ballsLevelModel.hintSuccess();
    }

    if (hintCount == 0) {
      if (_gameMode == storyMode) {
        //故事模式
        storyLevelModel.skipSuccess();
      } else if (_gameMode == normalMode) {
        normalLevelModel.skipSuccess();
      } else if (_gameMode == ballsMode) {
        ballsLevelModel.skipSuccess();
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
    if (!isGameStatusCorrect) {
      FlutterUmplus.failLevel(umentTag);
    }
    remoteConfigModel.cancel();
  }

  ///关卡成功时进行关卡统计
  void successLevelDotEvent() {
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
    //只有点击下一关按钮的时候 才考虑插屏
    if (ad) await showInterstitial(context);

    if (_startGameMode == normalMode) {
      //当前关卡是球球  判断下一关是否是球球
      if (_gameMode == ballsMode) {
        if (_customsPass + 1 <= gameNormalList.length - 1) {
          var nextLevelData = gameNormalList[_customsPass + 1];
          if (nextLevelData is GameBallsBean) {
            //下一关是球球
            ballsLevelModel.nextLevel();
            return;
          }
        }
      }

      normalLevelModel.nextLevel();
    } else if (_startGameMode == storyMode) {
      storyLevelModel.nextLevel();
    } else if (_startGameMode == ballsMode) {
      ballsLevelModel.nextLevel();
    }
  }

  void onAnswerTip() {
    umengEvent(name: 'game_answer_tip', map: {'level': umentTag});
    showAnswerAreaTipDialog(context);
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    timer?.cancel();
    ballsLevelModel?.dispose();
    normalLevelModel?.dispose();
    _commonLevelModel?.dispose();
    multipleAnswerModel?.dispose();
    storyLevelModel?.dispose();
    super.dispose();
  }

  ///游戏状态是否成功
  bool get isGameStatusCorrect => _gameStatus == GameStatus.correct;

  int get customsPass => _customsPass;

  GameProfileBean get gameProfile => _gameProfile;

  GameStatus get gameStatus => _gameStatus;

  set gameStatus(GameStatus status) {
    this._gameStatus = status;

    if (status == GameStatus.correct) FeedbackUtil.onceVibration();

    notifyListeners();
  }

  String get lightAnimationName => GameHelper.lightAnimationName(hintCount, _gameMode);

  int get gameMode => _gameMode;

  int get startGameMode => _startGameMode;
}
