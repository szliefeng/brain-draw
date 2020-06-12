import 'package:flutterhappydemo/model/provider/game_model.dart';
import 'package:flutterhappydemo/model/utils/tflite_utils.dart';
import 'dart:ui' as ui;
import 'dart:ui';

import 'paint_board_logic.dart';

class GameLogic implements PaintBoardListener {
  GameModel _model;

  TfliteUtils _tfliteUtils;

  GameLogic(this._model);

  void loadTflite() {
    _tfliteUtils = TfliteUtils.instance;
  }

  @override
  void onDetectImage(int paintIndex) async {
    if (!(_tfliteUtils?.isDetectAvailable ?? false)) return;

    ui.Image image = await _model.paintBoardModel.logic.getDetectImage();

    _tfliteUtils?.detectImage(image, paintIndex, _checkResult);
  }

  void _checkResult(List recognitions) {
    List list = recognitions.map((result) => result['label']).toList().cast();

    _model.text = list.toString();
    _model.refresh();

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
    _model.paintBoardModel.logic.clear();

    _model.text = null;
    _model.refresh();
  }
}
