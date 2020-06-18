import 'dart:ui' as ui;

import 'package:flutter/cupertino.dart';

import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/tflite_utils.dart';

enum GameStatus { normal, error, correct }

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

  GameModel(BuildContext context) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    loadTflite();
    _loadGameProfile();
  }

  void loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  ///加载当前关卡配置文件
  void _loadGameProfile() async {
    var sp = await SpUtil.getInstance();
    _customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    debugPrint("_customsPass --> $_customsPass");
    _gameProfile = gameProfileList[_customsPass];
    paintBoardModel.gameModel = this;
    paintBoardModel.color = _gameProfile.drawColor;
    notifyListeners();
  }

  ///显示识别后的结果
  void _showResult(List result) {
    var gameSize = gameEffectKey.currentContext.size;
    var conversionRect = GameHelper.conversionRect(_gameProfile.rectScope, gameSize);
    var offsetRect = GameHelper.offsetRect(paintBoardModel.size, gameSize, conversionRect);

    var checkRange = GameHelper.checkRange(offsetRect, paintBoardModel.centerOffset);

    debugPrint("list --> $result");

    if (result.contains(_gameProfile.answer)) {
      ///表示答案正确
      if (checkRange) {
        ///表示位置也正确
        showToast("答案正确，位置正确");
        _gameStatus = GameStatus.correct;
        paintBoardModel.lock = true;
        _hintCount = 2;
        onClear();
        notifyListeners();
      } else {
        ///表示位置错误
        showToast("答案正确，位置错误");
        _gameStatus = GameStatus.error;
        notifyListeners();
      }
    } else {
      ///表示答案错误
      showToast("答案错误");
      _gameStatus = GameStatus.error;
      notifyListeners();
    }
  }

  void nextLevel() async {
    _gameStatus = GameStatus.normal;
    _customsPass++;
    var sp = await SpUtil.getInstance();
    sp.putInt(SharedPreferencesKeys.customsPass, _customsPass);
    _loadGameProfile();
    paintBoardModel.lock = false;
  }

  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await paintBoardModel.getDetectImage();

    _tfliteUtils?.detectImage(image, paintIndex, _checkResult);
  }

  void _checkResult(List recognitions) {
    List list = recognitions.map((result) => result['label']).toList().cast();

    _showResult(list);

    notifyListeners();
  }

  void onClear() {
    paintBoardModel.clear();
  }

  bool usingTips() {
    if (_hintCount == 0) {
      showToast("没有更多提示了");
      return false;
    }
    _hintCount--;
    paintBoardModel.notifyListeners();
    //第二次提示答案后正确答案已经出来了，此时清除用户画板显示正确答案。
    if (_hintCount == 0) {
      onClear();
      notifyListeners();
    }
    return true;
  }

  ///是否显示Hit的动画状态
  bool isShowHitAnimation() {
    if (_gameStatus == GameStatus.correct || _hintCount == 0) {
      return true;
    }
    return false;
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
