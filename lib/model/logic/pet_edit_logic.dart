import 'package:bestBrain/model/provider/pet_edit_model.dart';

class PetEditLogic {
  PetEditModel _model;

  PetEditLogic(this._model);

  void getPetDecorationStyle() {
    _model.petDecorationStyle = _model.petModel.list[_model.tabIndex];
  }

  void onChangeTab(int index) {
    if (_model.tabIndex == index) return;

    _model.tabIndex = index;
    getPetDecorationStyle();
    _model.refresh();
  }

  void onCloseEdit() {
    _model.homeModel.logic.onExitPet();
  }
}
