import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';

class GameSceneSwitchModel with ChangeNotifier {
  ///显示宠物的手的动画
  bool _showPetHandAnim = false;

  bool get showPetHandAnim => _showPetHandAnim;

  CustomAnimationControl control = CustomAnimationControl.STOP;

  ///是否显示clear
  bool _showErase;

  bool get showErase => _showErase;

  set showErase(bool b) {
    this._showErase = b;
    notifyListeners();
  }

  ///表示场景转换类型， 1 表示 draw->erase  2表示 erase->draw
  int type;

  bool animEnd = true;

  void initSwitchAnim(int type) {
    debugPrint('initSwitchAnim');
    animEnd = false;
    this.type = type;
    if (type == 1) {
      _showPetHandAnim = true;
      _showErase = true;
    } else if (type == 2) {
      _showErase = false;
      control = CustomAnimationControl.PLAY_REVERSE_FROM_END;
    }
    notifyListeners();
  }

  void endSwitchAnim() {
    animEnd = true;
    type = null;
    _showPetHandAnim = false;
  }

  void startPetHandAnim() {
    _showPetHandAnim = true;
    notifyListeners();
  }

  void startHintAnim() {
    control = CustomAnimationControl.PLAY;
    notifyListeners();
  }

}
