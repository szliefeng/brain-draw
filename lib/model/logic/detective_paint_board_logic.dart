import 'package:bestBrain/model/provider/detective_paint_board_model.dart';

class DetectivePaintBoardLogic {
  DetectivePaintBoardModel _model;

  DetectivePaintBoardLogic(this._model);

  void onNext() {
    _model.detectiveModel.logic.onNext();
    _model.colorPaintBoardModel.logic
      ..setPaintedStatus(false)
      ..clearCache();
  }

  void onDone() {
    _model.detectiveModel.logic.onChoosePeople();
    _model.colorPaintBoardModel.logic
      ..setPaintedStatus(false)
      ..clearCache()
      ..lock();
    _model.isShowTool = false;
    _model.refresh();
  }

  void showTool(){
    _model.isShowTool = true;
    _model.refresh();
  }

  void unlock(){
    _model.colorPaintBoardModel.logic..setPaintedStatus(false)..unlock();
  }
}
