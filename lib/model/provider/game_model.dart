import 'package:flutter/cupertino.dart';
import 'package:flutterhappydemo/model/utils/tflite_utils.dart';
import 'package:provider/provider.dart';
import 'dart:ui' as ui;

import 'paint_board_model.dart';

class GameModel with ChangeNotifier implements PaintBoardListener {
  TfliteUtils _tfliteUtils;

  PaintBoardModel paintBoardModel;

  String text;

  GameModel(BuildContext context) {
    this.paintBoardModel = Provider.of<PaintBoardModel>(context, listen: false)..listener = this;
    loadTflite();
  }

  void loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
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
