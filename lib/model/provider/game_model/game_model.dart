import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/prompt_dialog.dart';
import 'package:bestBrain/dialog/rating_dialog.dart';
import 'package:bestBrain/dialog/select_mode_statistical_dialog.dart';
import 'package:bestBrain/dialog/share_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_test_mode_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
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

import '../global_model.dart';

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  GameDrawTipModel gameDrawTipModel;

  GameDrawAnswerModel gameDrawAnswerModel;

  RemoteConfigModel remoteConfigModel;

  GameTestModeModel gameTestModeModel;

  ///关卡
  int _customsPass = 0;

  ///提示次数,下一关时自动重新设置，次数用完就不能继续提示。
  int _hintCount = hintCountConfig;

  GameProfileBean _gameProfile;

  GameStatus _gameStatus = GameStatus.normal;

  final GlobalKey gameEffectKey = GlobalKey();

  Uint8List userDrawImage;

  Timer _timer;

  BuildContext context;

  bool _isShowTutorial = true;

  ///当前是否是选择的关卡
  int selectLevel;

  ///当前游戏模式
  GameMode _gameMode = GameMode.normal;

  ///故事进度
  int _storySchedule = 0;
  GameStoryBean _gameStory;

  GameModel(this.context, {this.selectLevel}) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    this.gameDrawTipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    this.gameDrawAnswerModel = Provider.of<GameDrawAnswerModel>(context, listen: false);
    this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);
    this.gameTestModeModel = Provider.of<GameTestModeModel>(context, listen: false);

    _loadTflite();
    _loadGameProfile(level: selectLevel).then((value) {
      //第一关
      GameHelper.firstShowTutorialDialog(context, _customsPass, _timer);
    });
  }

  void _loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  ///加载当前关卡配置文件
  Future _loadGameProfile({int level}) async {
    if (level != null) {
      _customsPass = level;
    } else {
      var sp = await SpUtil.instance;
      _customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    }

    userDrawImage = null;

    //判断是否是故事关卡
    _gameStory = GameHelper.isStoryLevel(gameProfileList[customsPass]);
    if (_gameStory != null) {
      //故事模式
      _gameMode = GameMode.story;
      _gameProfile = _gameStory.profileList[_storySchedule];
    } else {
      //普通模式
      _gameMode = GameMode.normal;
      _gameProfile = gameProfileList[_customsPass];
    }

    //事件
    FlutterUmplus.startLevel("${_gameProfile.umentTag}");

    //设置画笔颜色
    paintBoardModel.color = _gameProfile.drawColor;
    notifyListeners();

    ///打点开启第一关
    if (_customsPass == 0 && !await AdjustHelper.onlyOnceSp(AdjustHelper.open_level_1)) {
      AdjustHelper.adjustTrackEvent(AdjustHelper.open_level_1);
      AdjustHelper.setOnlyOnceSp(AdjustHelper.open_level_1);
    }

    //第三关
    _timer = Timer(Duration(milliseconds: 1000), () {
      GameHelper.showDefaultRewardDialog(context, _customsPass);
    });

    //配置特定关卡弹出的奖励label
    if (_hintCount == hintCountConfig) {
      remoteConfigModel.configLevel(context, _customsPass + 1);
    }

    if(_gameProfile.animationEffect != null){
      _hintCount = hintCountConfig;
    }else{
      _hintCount = hintCountConfig - 1;
    }

    //加载范围框
    gameDrawAnswerModel.loadRangeBoxImage(_gameProfile, context);

    //显示提示引导教程，第二关
    _showTipTutorial();
  }

  ///下一个关卡
  void nextLevel() async {
    if (_isAllPassCustoms) {
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }
    //当在第四关的时候要弹出一个去评价的弹窗。
    if (_customsPass == 3 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showRatingDialog)) {
      await showRatingDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showRatingDialog);
    }
    //当在第6关的时候弹出一个统计用户选择模式的弹窗。
    if (_customsPass == 5 && !await AdjustHelper.onlyOnceSp(SharedPreferencesKeys.showSelectModeDialog) && remoteConfigModel.openModeStatistics) {
      await showSelectModeStatisticalDialog(context);
      AdjustHelper.setOnlyOnceSp(SharedPreferencesKeys.showSelectModeDialog);
    }

    //恢复默认配置，并且加载下一关的数据
    _gameStatus = GameStatus.normal;
    _loadGameProfile();

    _hintCount = hintCountConfig;
    onClear();
    paintBoardModel.lock = false;
  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await paintBoardModel.getDetectImage();

    gameTestModeModel.testDetectImage(image);

    var recognitions =
        await _tfliteUtils?.detectImage(image, paintIndex, _gameProfile.tfResultCount, _gameProfile.tfThreshold);

    recognitions = await GameHelper.specialLevel(recognitions, _gameProfile, paintIndex, image, _tfliteUtils);

    image.dispose();

    if (recognitions != null) {
      _checkResult(recognitions);
    }
  }

  ///检查结果
  void _checkResult(List recognitions) async {
    gameTestModeModel.testCheckResult(context, _gameProfile, recognitions);

    List list = recognitions.map((result) => result['label']).toList().cast();
    debugPrint("list --> $list");

    _showResult(list);

    notifyListeners();
  }

  ///显示识别后的结果
  void _showResult(List result) async {
    bool isContains = GameHelper.isContainsAnswer(result,_gameProfile);

    if (TEST_DETECT) {
      gameTestModeModel.testShowResult(isContains);
    } else {
      if (isContains) {
        ///表示答案正确
        successLevelDotEvent();
        if (_gameMode == GameMode.story && _storySchedule != _gameStory.profileList.length - 1) {
          //故事模式并且进度没有满
          _nextStorySchedule();
        } else {
          _storySchedule = 0;
          await _getEmptyLevelUserDrawImage();
          _gameStatus = GameStatus.correct;
          paintBoardModel.lock = true;
          _hintCount = hintCountConfig;
          onClear();
          gameDrawAnswerModel.passLevel();

          GameHelper.saveCustomsPass(pass: selectLevel);
          selectLevel = null;
        }
      } else {
        //表示答案错误
        umengEvent(name: "game_wrong_v2", label: "${_gameProfile.umentTag}");
        gameDrawTipModel.showDrawTip(DrawTipStatus.wrong);
        _gameStatus = GameStatus.error;
        notifyListeners();
      }
    }
  }

  ///清除画板
  void onClear() {
    umengEvent(name: "game_Clear");
    paintBoardModel.clear();
    gameDrawTipModel.drawTipStatus = DrawTipStatus.noTip;
  }

  Future _getEmptyLevelUserDrawImage() async {
    if (_gameProfile.animationEffect == null) {
      var image = await paintBoardModel.getDrawImage(gameEffectKey);
      var byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      userDrawImage = byteData.buffer.asUint8List();
    }
  }

  ///底部清除按钮
  void onBottomClear(BuildContext context, FlareControls controls) {
    MusicPlayUtil.playButtonMusic(context);
    if (isShowTutorial) {
      return;
    }
    _gameStatus = GameStatus.normal;
    onClear();
    notifyListeners();
    controls.play("xiangpica", mixSeconds: 0.0);
  }

  void onShare(BuildContext context) {
    MusicPlayUtil.playButtonMusic(context);
    if (_gameProfile.animationEffect == null) {
      showShareDialog(context, image: userDrawImage,umentTag: _gameProfile.umentTag);
    }else{
      showShareDialog(context, gameProfileBean: _gameProfile,umentTag: _gameProfile.umentTag);
    }
  }

  ///返回按钮
  void onTopBack(BuildContext context, String isBackHome) async {
    umengEvent(name: "game_back");
    MusicPlayUtil.playButtonMusic(context);
    if (isShowTutorial) {
      return;
    }
    Provider.of<GlobalModel>(context, listen: false).tipChangeStr = "";
    await showInterstitialFuture(context);
    failLevelDotEvent();

    if (isBackHome == "true") {
      PageConfig.instance.startHomePage(context);
    } else {
      Navigator.of(context).pop();
    }
  }

  DateTime _lassPressedAt;

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    //关卡等于0，此时不需要提示
    if (_customsPass == 0 || _isShowTutorial) {
      return false;
    }

    //防抖功能，防止用户快速点击
    if (_lassPressedAt != null && DateTime.now().difference(_lassPressedAt) < Duration(milliseconds: 500)) {
      return false;
    }
    _lassPressedAt = DateTime.now();

    //能否使用提示，当提示还剩一次时显示跳过。跳过不需要扣除道具。
    var isSkip;
    if (_hintCount == 1) {
      isSkip = true;
      FlutterUmplus.use(UmengFlag.skipItem, 1, 0);
    } else {
      isSkip = await Provider.of<GlobalModel>(context, listen: false).logic.reduceTipCount(1);
      if (isSkip && _hintCount == 3) {
        FlutterUmplus.use(UmengFlag.showRangeItem, 1, 1);
      } else if (isSkip && _hintCount == 2) {
        FlutterUmplus.use(UmengFlag.showAnswerItem, 1, 1);
      }
    }

    if (isSkip) {
      //表示可以使用tip提示
      return _hintSuccess(context);
    } else {
      //是否成功看完激励广告。
      var isReward = await showPromptDialog(context);
      if (isReward) {
        if (_hintCount == 3) {
          FlutterUmplus.use(UmengFlag.rewardRangeItem, 1, 0);
        } else if (_hintCount == 2) {
          FlutterUmplus.use(UmengFlag.rewardAnswerItem, 1, 0);
        }
        return _hintSuccess(context);
      }
    }

    return false;
  }

  /// 提示答案
  bool _hintSuccess(BuildContext context) {
    ///去掉奖励label的显示
    remoteConfigModel.cancel();

    _hintCount--;
    gameDrawAnswerModel.notifyListeners();

    //提示成功后，状态不应该标注为错误，并且应该取消当前这次识别
    _gameStatus = GameStatus.normal;
    paintBoardModel.cancelDetectImage();
    notifyListeners();

    //打点
    umengEvent(name: "game_using_tips_v4", label: "${_customsPass + 1}_${_gameProfile.umentTag}_${3 - _hintCount}");

    //提示机会已经用完，此时清除用户画板。
    if (_hintCount == 0) {
      onClear();

      //跳过下一关
      debugPrint("跳过下一关");
      successLevelDotEvent();

      if (_gameMode == GameMode.story && _storySchedule != _gameStory.profileList.length - 1) {
        //故事模式并且进度没有满
        _nextStorySchedule();
      } else {
        _storySchedule = 0;
        GameHelper.saveCustomsPass(pass: selectLevel);
        selectLevel = null;
        nextLevel();
      }
    }
    return true;
  }

  void _nextStorySchedule() {
    _storySchedule++;
    _hintCount = hintCountConfig;
    onClear();
    gameDrawAnswerModel.passLevel();
    _loadGameProfile();
    paintBoardModel.lock = false;
    _gameStatus = GameStatus.normal;
  }

  ///关卡失败时进行关卡统计
  void failLevelDotEvent() {
    if (!isGameStatusCorrect) {
      FlutterUmplus.failLevel(_gameProfile.umentTag);
    }
    remoteConfigModel.cancel();
  }

  ///关卡成功时进行关卡统计
  void successLevelDotEvent() {
    FlutterUmplus.finishLevel(_gameProfile.umentTag);
  }

  _showTipTutorial() async {
    paintBoardModel.lock = true;
    _isShowTutorial = true;
    notifyListeners();
    var spUtil = await SpUtil.instance;
    if (_customsPass == 1 && !(spUtil.getBool(SharedPreferencesKeys.isShowTipTutorial) ?? false)) {
      _timer = Timer(Duration(milliseconds: 1000), () {
        GameHelper.showTutorial(context, () {
          _hintSuccess(context);
        }, () {
          paintBoardModel.lock = false;
          _isShowTutorial = false;
          notifyListeners();
        });
      });
    } else {
      paintBoardModel.lock = false;
      _isShowTutorial = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  ///是否通过所有关卡
  bool get _isAllPassCustoms => _customsPass >= gameProfileList.length - 1;

  ///游戏状态是否成功
  bool get isGameStatusCorrect => _gameStatus == GameStatus.correct;

  int get customsPass => _customsPass;

  GameProfileBean get gameProfile => _gameProfile;

  GameStatus get gameStatus => _gameStatus;

  set gameStatus(GameStatus status) {
    this._gameStatus = status;
    notifyListeners();
  }

  int get hintCount => _hintCount;

  bool get isShowTutorial => _isShowTutorial;

  String get lightAnimationName => GameHelper.lightAnimationName(_hintCount);
}
