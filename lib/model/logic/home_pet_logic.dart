import 'package:bestBrain/model/provider/home_pet_model.dart';

class HomePetLogic {
  HomePetModel _model;

  HomePetLogic(this._model);

  void onSceneUpgrade() {}

  void onPetEdit() {
    _model.homeModel.logic.onEnterPetEdit();
  }
}
