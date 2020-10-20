import 'package:bestBrain/model/provider/pet_edit_model.dart';

class PetEditLogic {
  PetEditModel _model;

  PetEditLogic(this._model);

  void getPetDecorationStyle() {
    _model.petDecorationStyle = _model.petModel.list[_model.tabIndex];
  }

  void onTab(int index) {
    _model.isEdit = true;
    _model.tabIndex = index;
    getPetDecorationStyle();
    _model.refresh();
  }

  void onChangeTab(int index) {
    if (_model.tabIndex == index) return;

    _model.tabIndex = index;
    getPetDecorationStyle();
    _model.refresh();
  }

  void onCloseEdit() {
    _model.isEdit = false;
    _model.refresh();
  }
}
