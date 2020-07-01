import 'dart:async';
import 'dart:ui' as ui;

import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/rating_dialog.dart';
import 'package:bestBrain/dialog/tutorial_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/image_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:path_drawing/path_drawing.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/tflite_utils.dart';

import 'package:flutter_umplus/flutter_umplus.dart';

enum GameStatus { normal, error, correct }

enum DrawTipStatus { noTip, wrong, correctButLocationWrong }

const String pathRangeBoxOne = "M242.43,556.4c104.84-5.78,209.92-5.78,314.76,0c5.96,0.33,11.02,4.53,11.29,9.36c5.95,106.21,5.95,212.66,0,318.87c-0.27,4.83-5.34,9.03-11.29,9.36c-104.84,5.78-209.92,5.78-314.76,0c-5.96-0.33-11.02-4.53-11.29-9.36c-5.95-106.21-5.95-212.66,0-318.87C231.41,560.93,236.47,556.73,242.43,556.4z";
const String pathRangeBoxTwo = "M242.43,136.4c104.84-5.78,209.92-5.78,314.76,0c5.96,0.33,11.02,4.53,11.29,9.36c5.95,106.21,5.95,212.66,0,318.87c-0.27,4.83-5.34,9.03-11.29,9.36c-104.84,5.78-209.92,5.78-314.76,0c-5.96-0.33-11.02-4.53-11.29-9.36c-5.95-106.21-5.95-212.66,0-318.87C231.41,140.93,236.47,136.73,242.43,136.4z";

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  ///关卡
  int _customsPass = 0;

  ///提示次数,下一关时自动设置两次，次数用完就不能继续提示。
  int _hintCount = 2;

  GameProfileBean _gameProfile;

  GameStatus _gameStatus = GameStatus.normal;

  final GlobalKey gameEffectKey = GlobalKey();

  Timer _timer;

  ///提示答案的image
  ui.Image tipAnswerImage;

  Path rangeBoxOnePath;

  Path rangeBoxTwoPath;

  GameModel(BuildContext context) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    loadTflite();
    loadRangeBoxImage();
    _loadGameProfile().then((value) => {_showTutorialDialog(context)});
  }

  void loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  Future loadRangeBoxImage() async {
    rangeBoxOnePath = parseSvgPathData(pathRangeBoxOne);
    rangeBoxTwoPath = parseSvgPathData(pathRangeBoxTwo);
  }

  Future _loadTipAnswer() async {
    tipAnswerImage?.dispose();
    tipAnswerImage = null;
    tipAnswerImage = await ImageUtils.getImageAsset(_gameProfile.tipAnswer);
  }

  ///加载当前关卡配置文件
  Future _loadGameProfile() async {
    var sp = await SpUtil.getInstance();
    _customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    FlutterUmplus.startLevel("$_customsPass");
    _gameProfile = gameProfileList[_customsPass];
    umengEvent(name: "start_level_v2", label: "${_gameProfile.umentTag}");
    await _loadTipAnswer();
    paintBoardModel.gameModel = this;
    paintBoardModel.color = _gameProfile.drawColor;
    notifyListeners();
  }

  ///在第一关的时候去显示引导弹窗
  void _showTutorialDialog(BuildContext context) async {
    var spUtil = await SpUtil.instance;
    if (!(spUtil.getBool(SharedPreferencesKeys.isFirstApp) ?? false)) {
      if (_customsPass == 0) {
        _timer = Timer(Duration(milliseconds: 1500), () {
          spUtil.putBool(SharedPreferencesKeys.isFirstApp, true);
          umengEvent(name: "show_tutorial_dialog");
          showTutorialDialog(context);
        });
      }
    }
  }

  DrawTipStatus drawTipStatus = DrawTipStatus.noTip;

  Timer _drawTipTimer;

  void _showDrawTip(DrawTipStatus tipStatus) {
    _drawTipTimer?.cancel();
    drawTipStatus = tipStatus;
    notifyListeners();

    ///2秒过后自动隐藏
    _drawTipTimer = Timer(Duration(milliseconds: 2000), () {
      drawTipStatus = DrawTipStatus.noTip;
      notifyListeners();
    });
  }

  ///显示识别后的结果
  void _showResult(List result) {
    var gameSize = gameEffectKey.currentContext.size;
    var conversionRect = GameHelper.conversionRect(_gameProfile.rectScope, gameSize);
    var offsetRect = GameHelper.offsetRect(paintBoardModel.size, gameSize, conversionRect);

    var checkRange = GameHelper.checkRange(offsetRect, paintBoardModel.centerOffset);

    debugPrint("list --> $result");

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
      if (checkRange) {
        ///表示位置也正确
        umengEvent(name: "game_correct_v2", label: "${_gameProfile.umentTag}");
        _gameStatus = GameStatus.correct;
        paintBoardModel.lock = true;
        _hintCount = 2;
        onClear();
      } else {
        ///表示位置错误
        umengEvent(name: "game_correct_but_location_wrong_v2", label: "${_gameProfile.umentTag}");
        _showDrawTip(DrawTipStatus.correctButLocationWrong);
        _gameStatus = GameStatus.error;
        notifyListeners();
      }
    } else {
      ///表示答案错误
      umengEvent(name: "game_wrong_v2", label: "${_gameProfile.umentTag}");
      _showDrawTip(DrawTipStatus.wrong);
      _gameStatus = GameStatus.error;
      notifyListeners();
    }
  }

  ///是否通过所有关卡
  bool _isAllPassCustoms() {
    if (_customsPass == gameProfileList.length - 1) {
      ///表示已通关。
      return true;
    }
    return false;
  }

  ///下一个关卡
  void nextLevel(BuildContext context) async {
    FlutterUmplus.finishLevel("${_gameProfile.umentTag}");

    if (_isAllPassCustoms()) {
      ///表示已通关。
      umengEvent(name: "have_customs_clearance");
      PageConfig.instance.startGameCompletePage(context, replace: true);
      return;
    }

    umengEvent(name: "next_level_v2", label: "curLevel ${_gameProfile.umentTag}");

    //TODO 当在第三关的时候要弹出一个去评价的弹窗。
    if (_customsPass == 2) {
      await showRatingDialog(context);
    }

    _gameStatus = GameStatus.normal;
    _customsPass++;
    _saveCustomsPass();
    _loadGameProfile();
    paintBoardModel.lock = false;
  }

  ///检测图片
  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await paintBoardModel.getDetectImage();

    _tfliteUtils?.detectImage(image, paintIndex, _checkResult);
  }

  ///显示结果
  void _checkResult(List recognitions) {
    List list = recognitions.map((result) => result['label']).toList().cast();

    _showResult(list);

    notifyListeners();
  }

  ///清除画板
  void onClear() {
    umengEvent(name: "game_Clear");
    paintBoardModel.clear();
    drawTipStatus = DrawTipStatus.noTip;
    notifyListeners();
  }

  ///表示没有更多的提示
  bool isNoMoreTip = false;

  Timer _hintTipTimer;

  ///使用提示
  Future<bool> usingTips(BuildContext context) async {
    if (_customsPass == 0) {
      _showNoMoreTip();
      return false;
    }
    if (_hintCount == 0) {
      umengEvent(name: "no_more_tips");
      _showNoMoreTip();
      return false;
    }

    if (isRelease) {
      var isShow = await showRewarded(context);
      if (!isShow) {
        return false;
      }
    }

    _hintCount--;
    umengEvent(name: "game_using_tips_v2", label: "${_gameProfile.umentTag} remaining $_hintCount");

    paintBoardModel.notifyListeners();
    //第二次提示答案后正确答案已经出来了，此时清除用户画板显示正确答案。
    if (_hintCount == 0) {
      onClear();
    }

    return true;
  }

  void _showNoMoreTip() {
    _hintTipTimer?.cancel();
    isNoMoreTip = true;
    notifyListeners();

    ///2秒过后自动隐藏
    _hintTipTimer = Timer(Duration(milliseconds: 2000), () {
      isNoMoreTip = false;
      notifyListeners();
    });
  }

  ///是否显示Hit的动画状态
  bool isShowHitAnimation() {
    if (_gameStatus == GameStatus.correct) {
      return true;
    }
    return false;
  }

  ///保存当前关卡数据
  void _saveCustomsPass() async {
    var sp = await SpUtil.getInstance();
    sp.putInt(SharedPreferencesKeys.customsPass, _customsPass);
  }

  @override
  void dispose() {
    if (_gameStatus == GameStatus.correct) {
      _customsPass++;
      _saveCustomsPass();
    }
    _drawTipTimer?.cancel();
    _hintTipTimer?.cancel();
    _timer?.cancel();
    super.dispose();
  }

  int get customsPass => _customsPass;

  GameProfileBean get gameProfile => _gameProfile;

  GameStatus get gameStatus => _gameStatus;

  set gameStatus(GameStatus status) {
    this._gameStatus = status;
    notifyListeners();
  }

  int get hintCount => _hintCount;
}
