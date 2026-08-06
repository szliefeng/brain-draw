import 'dart:async';

import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:flutter/material.dart';

class GameHelpModel extends ChangeNotifier {

  ///提示用户结果的状态
  DrawTipStatus _drawTipStatus = DrawTipStatus.noTip;

  DrawTipStatus get drawTipStatus => _drawTipStatus;

  set drawTipStatus(DrawTipStatus status) {
    _drawTipStatus = status;
    notifyListeners();
  }

late   Timer _drawTipTimer;

  void showDrawTip(DrawTipStatus tipStatus) {
    _drawTipTimer?.cancel();
    _drawTipStatus = tipStatus;
    notifyListeners();

    ///2秒过后自动隐藏
    _drawTipTimer = Timer(Duration(milliseconds: 2000), () {
      _drawTipStatus = DrawTipStatus.noTip;
      notifyListeners();
    });
  }

  ///5s无操作
late   Timer _noOperationTimer;

  bool _isNoOperation = false;

  bool get isNoOperation => _isNoOperation;

  void noOperationShake({VoidCallback? onNext}) {
    ///5秒无操作
    _noOperationTimer = Timer(Duration(seconds: noOperationShakeTime), () {
      onNext!();
      _isNoOperation = true;
      notifyListeners();
    });
  }

  void cancelNoOperationTimer() {
    _isNoOperation = false;
    _noOperationTimer?.cancel();
  }

  ///识别的次数
  int _detectNum = 0;

  int get detectNum => _detectNum;

  void resetDetectNum() {
    _detectNum = 0;
  }

  void addDetectNum() {
    _detectNum++;
  }

  ///显示第6关需要思考的标记
  bool _isShowNeedGuess = false;

  bool get isShowNeedGuess => _isShowNeedGuess;

  void showNeedGuess() {
    _isShowNeedGuess = true;
    notifyListeners();
  }

  void hideNeedGuess({VoidCallback? onHide}) {
    _isShowNeedGuess = false;
    onHide?.call();
    notifyListeners();
  }

  ///教程遮罩层Key
  static GlobalKey<OverlayState> overlayKey = GlobalKey<OverlayState>();

  //教程步骤Key
  static GlobalKey hintKey = GlobalKey();

  bool _isShowTutorial = false;

  bool get isShowTutorial => _isShowTutorial;

  set isShowTutorial(bool b) {
    _isShowTutorial = b;
    notifyListeners();
  }

  ///超过多少人
late   String _moreThanLabel;

  String get moreThanLabel => _moreThanLabel;

  bool _showMoreThan = false;

  bool get showMoreThan => _showMoreThan;

late   Timer _moreThanTimer;

  ///显示超过多少比例的标签
  Future<bool> showMoreThanLabel(int customsPass) async {
    if (levelPlayerData.containsKey(customsPass + 1) && !await AdjustHelper.onlyOnceSp("more_than_${customsPass + 1}")) {
      _showMoreThan = true;
      _moreThanLabel = "${levelPlayerData[customsPass + 1]}%";
      notifyListeners();

      _moreThanTimer = Timer(Duration(seconds: 3), () {
        _showMoreThan = false;
        notifyListeners();
      });
      AdjustHelper.setOnlyOnceSp("more_than_${customsPass + 1}");
      return true;
    }
    return false;
  }

  ///表示最小错误位置
  dynamic minErrorIndex;


  @override
  void dispose() {
    _drawTipTimer?.cancel();
    _noOperationTimer?.cancel();
    _moreThanTimer?.cancel();
    super.dispose();
  }
}
