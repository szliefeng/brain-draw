import 'dart:ui' as ui;
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:flutter/cupertino.dart';

import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:bestBrain/utils/tflite_utils.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  ///关卡
  int _customsPass = 0;

  int get customsPass => _customsPass;

  GameProfileBean _gameProfile;

  GameProfileBean get gameProfile => _gameProfile;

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
    var sp = await SpUtil.instance;
    _customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    debugPrint("_customsPass --> $_customsPass");
    _gameProfile = gameProfileList[_customsPass];
    notifyListeners();
  }

  ///显示识别后的结果
  void _showResult(List result) {
    if (result.contains(_gameProfile.answer)) {
      showToast("答案正确");
      _nextLevel();
    } else {
      ///表示答案错误
      showToast("答案错误");
    }
  }

  void _nextLevel() async {
    onClear();
    _customsPass++;
    var sp = await SpUtil.instance;
    sp.putInt(SharedPreferencesKeys.customsPass, _customsPass);
    _loadGameProfile();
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
    notifyListeners();
  }
}
