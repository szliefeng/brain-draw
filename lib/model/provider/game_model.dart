import 'dart:ui' as ui;
import 'package:flutter/cupertino.dart';

import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:bestBrain/model/utils/tflite_utils.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  String text;

  ///原素材的宽
  double _materialWidth = 360;

  ///原素材的高
  double _materialHeight = 640;

  ///表示当前游戏界面的key
  final GlobalKey gameGlobalKey = GlobalKey();

  ///关卡
  int _customsPass = 0;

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
  void _loadGameProfile() {
    _gameProfile = gameProfileList[_customsPass];
    paintBoardModel.gameProfile = _gameProfile;
    notifyListeners();
  }

  ///校验范围，以用户画出的范围中心点和初始的范围区域进行判断，避免用户画到范围之外。
  bool _checkRange() {
    var scope = _conversionRect(_gameProfile.rectScope);
    debugPrint("scope --> ${scope.toString()}");
    if (paintBoardModel.centerOffset.dx < scope.left + scope.width &&
        paintBoardModel.centerOffset.dx > scope.left &&
        paintBoardModel.centerOffset.dy < scope.top + scope.height &&
        paintBoardModel.centerOffset.dy > scope.top) {
      return true;
    }
    return false;
  }

  ///根据实际屏幕大小转换验证范围
  RectScope _conversionRect(RectScope rectScope) {
    double scaleX = paintBoardModel.size.width / _materialWidth;
    double scaleY = paintBoardModel.size.height / _materialHeight;
    return RectScope(rectScope.left * scaleX, rectScope.top * scaleY, rectScope.width * scaleX,
        rectScope.height * scaleY);
  }

  ///显示识别后的结果
  void _showResult(List result) {
    var checkRange = _checkRange();
    debugPrint("check --> $checkRange");

    if (result.contains(_gameProfile.answer)) {
      ///表示答案正确
      if (checkRange) {
        ///表示位置也正确
        showToast("答案正确，位置正确");
      } else {
        ///表示位置错误
        showToast("答案正确，位置错误");
      }
    } else {
      ///表示答案错误
      showToast("答案错误");
    }
  }

  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await paintBoardModel.getDetectImage();

    _tfliteUtils?.detectImage(image, paintIndex, _checkResult);
  }

  void _checkResult(List recognitions) {
    List list = recognitions.map((result) => result['label']).toList().cast();

    text = list.toString();

    _showResult(list);

    notifyListeners();

//    if (list.contains(_model.word.name)) {
//      //猜对
//      umengEvent(name: 'game_guess_success', label: '${_model.word.name}');
//
//      _model.textSwitchModel.logic.addSuccessLabel(_model.word.name);
//    } else {
//      //没有正确答案
//      if (_isGuide) {
//        _clear();
//        _model.gameGuideModel.logic.tipTryAgain();
//      } else {
//        _model.textSwitchModel.logic.addErrorLabels(list);
//      }
//    }
  }

  void onClear() {
    paintBoardModel.clear();
    text = null;
    notifyListeners();
  }
}
