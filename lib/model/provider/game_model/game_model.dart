import 'dart:async';
import 'dart:ui' as ui;

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/rating_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile.dart';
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

  ///关卡
  int _customsPass = 0;

  ///提示次数,下一关时自动设置两次，次数用完就不能继续提示。
  int _hintCount = hintCountConfig;

  GameProfileBean _gameProfile;

  GameStatus _gameStatus = GameStatus.normal;

  final GlobalKey gameEffectKey = GlobalKey();

  Timer _timer;

  GameModel(BuildContext context) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    this.gameDrawTipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    this.gameDrawAnswerModel = Provider.of<GameDrawAnswerModel>(context, listen: false);

    _loadTflite();
    _loadGameProfile().then((value) {
      gameDrawAnswerModel.loadRangeBoxImage(_gameProfile);
      GameHelper.firstShowTutorialDialog(context, _customsPass, _timer);
    });
  }

  void _loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  ///加载当前关卡配置文件
  Future _loadGameProfile() async {
    var sp = await SpUtil.getInstance();
    _customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    _gameProfile = gameProfileList[_customsPass];

    //事件
    FlutterUmplus.startLevel("${_gameProfile.umentTag}");

    ///打点开启第一关
    if (_customsPass == 0) {
      AdjustHelper.adjustTrackEvent(AdjustHelper.open_level_1);
    }

    //设置画笔颜色
    paintBoardModel.color = _gameProfile.drawColor;
    notifyListeners();
    //延时加载第一关的答案
    Future.delayed(Duration(milliseconds: 500), () async {
      if (_customsPass == 0) {
        await gameDrawAnswerModel.loadTipAnswer(_gameProfile);
      }
    });
  }

  ///下一个关卡
  void nextLevel(BuildContext context) async {
    if (_isAllPassCustoms) {
      ///表示已通关。
      umengEvent(name: "have_customs_clearance");
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }
    //当在第三关的时候要弹出一个去评价的弹窗。
    if (_customsPass == 2) {
      await showRatingDialog(context);
    }

    _gameStatus = GameStatus.normal;
    _customsPass++;
    GameHelper.saveCustomsPass(_customsPass);
    _loadGameProfile().then((value) => {gameDrawAnswerModel.loadRangeBoxImage(_gameProfile)});

    _hintCount = hintCountConfig;
    onClear();
    paintBoardModel.lock = false;
  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await paintBoardModel.getDetectImage();

    _tfliteUtils?.detectImage(image, paintIndex, _checkResult);
  }

  ///检查结果
  void _checkResult(List recognitions) {
    List list = recognitions.map((result) => result['label']).toList().cast();
    debugPrint("list --> $list");

    _showResult(list);

    notifyListeners();
  }

  ///显示识别后的结果
  void _showResult(List result) {
    var gameSize = gameEffectKey.currentContext.size;
    var conversionRect = GameHelper.conversionRect(_gameProfile.rectScope, gameSize);
    var offsetRect = GameHelper.globalKeyOffsetRect(gameEffectKey, gameDrawAnswerModel.paintKey, conversionRect);
    //是否在范围里
    var checkRange = GameHelper.checkRange(offsetRect, paintBoardModel.centerOffset);

    bool isContains;

    for (String answer in _gameProfile.answer) {
      if (result.contains(answer)) {
        isContains = true;
        break;
      } else {
        isContains = false;
      }
    }

    if (isContains) {
      ///表示答案正确
//      if (checkRange) {
      ///表示位置也正确
      FlutterUmplus.finishLevel("${_gameProfile.umentTag}");

      _gameStatus = GameStatus.correct;
      paintBoardModel.lock = true;
      _hintCount = hintCountConfig;
      onClear();
      gameDrawAnswerModel.notifyListeners();
//      } else {
//        ///表示位置错误
//        umengEvent(name: "game_correct_but_location_wrong_v2", label: "${_gameProfile.umentTag}");
//        _showDrawTip(DrawTipStatus.correctButLocationWrong);
//        _gameStatus = GameStatus.error;
//        notifyListeners();
//      }
    } else {
      ///表示答案错误
      umengEvent(name: "game_wrong_v2", label: "${_gameProfile.umentTag}");
      gameDrawTipModel.showDrawTip(DrawTipStatus.wrong);
      _gameStatus = GameStatus.error;
      notifyListeners();
    }
  }

  ///清除画板
  void onClear() {
    umengEvent(name: "game_Clear");
    paintBoardModel.clear();
    gameDrawTipModel.drawTipStatus = DrawTipStatus.noTip;
  }

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    if (_customsPass == 0) {
      gameDrawTipModel.showNoMoreTip();
      return false;
    }
    if (_hintCount == 0) {
      umengEvent(name: "no_more_tips");
      gameDrawTipModel.showNoMoreTip();
      return false;
    }

    var bool = await Provider.of<GlobalModel>(context, listen: false).logic.reduceTipCount(1);
    if (bool) {
      ///表示可以使用tip提示
      return _hintSuccess();
    } else {
      PageConfig.instance.startStorePage(context);
    }

    return false;
  }

  /// 提示答案
  bool _hintSuccess() {
    _hintCount--;
    umengEvent(name: "game_using_tips_v2", label: "${_gameProfile.umentTag} remaining $_hintCount");
    gameDrawAnswerModel.notifyListeners();

    //提示机会已经用完，此时清除用户画板。
    if (_hintCount == 0) {
      onClear();
    }
    return true;
  }

  ///关卡失败时进行关卡统计
  void failLevelDotEvent() {
    if (!isGameStatusCorrect) {
      FlutterUmplus.failLevel(_gameProfile.umentTag);
    }
  }

  void successLevelDotEvent(){
    FlutterUmplus.finishLevel(_gameProfile.umentTag);
  }

  @override
  void dispose() {
    if (_gameStatus == GameStatus.correct) {
      _customsPass++;
      GameHelper.saveCustomsPass(_customsPass);
    }
    _timer?.cancel();
    super.dispose();
  }

  ///是否通过所有关卡
  bool get _isAllPassCustoms =>_customsPass == gameProfileList.length - 1;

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
}
