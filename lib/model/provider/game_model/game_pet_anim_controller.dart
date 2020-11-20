import 'package:bestBrain/widgets/pet_anim_controller.dart';
import 'package:flutter/cupertino.dart';

class GamePetAnimControllerModel{

  PetDuckAnimController _controller;

  set controller(PetDuckAnimController controller){
    this._controller = controller;
  }

  PetDuckAnimController get controller => _controller;

  void forTheBrand(bool isScopeDetection){
    debugPrint("for the brand --> $isScopeDetection");
    if(isScopeDetection){
      _controller?.setBrandIndex(3);
    }else{
      _controller?.setBrandIndex(2);
    }
  }

  void hiddenBrand(){
    debugPrint("hiddenBrand");
    _controller?.setBrandIndex(0);
  }

}