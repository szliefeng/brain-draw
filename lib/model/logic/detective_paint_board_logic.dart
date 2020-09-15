import 'package:bestBrain/model/provider/detective_paint_board_model.dart';

class DetectivePaintBoardLogic {
  DetectivePaintBoardModel _model;

  DetectivePaintBoardLogic(this._model);

  void onNext() {
    _model.detectiveModel.logic.onNext();
    _model.colorPaintBoardModel.logic
      ..clearCache();
    _model.isPainted = false;
    _model.refresh();
  }

  void onDone() {
    _model.detectiveModel.logic.onChoosePeople();
    _model.colorPaintBoardModel.logic
      ..clearCache()
      ..lock();
    _model.isShowTool = false;
    _model.refresh();
  }

  void restart(){
    _model.isShowTool = true;
    _model.isShowClear = true;
    _model.isPainted = false;

    _model.refresh();
  }

  void unlock(){
    _model.colorPaintBoardModel.logic..unlock();
  }

  void onClear(){
    _model.isShowClear = false;
    _model.isPainted = false;
    _model.colorPaintBoardModel.logic..clear();
    _model.refresh();
  }

  void downCallback(){
    _model.isPainted = true;
    _model.isShowClear = false;
    _model.refresh();
  }
}
