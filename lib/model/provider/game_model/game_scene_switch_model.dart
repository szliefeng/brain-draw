import 'package:flutter/material.dart';
import 'package:simple_animations/simple_animations.dart';
import 'dart:async';
import 'package:supercharged/supercharged.dart';

enum SwitchSceneStatus{
  none,
  drawToErase,
  eraseToDraw,
}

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

  ///表示场景转换类型
  SwitchSceneStatus status;

  bool showEraseTip = false;

  Timer _timer;

  void initSwitchAnim(SwitchSceneStatus status) {
    debugPrint('initSwitchAnim');
    this.status = status;
    if (status == SwitchSceneStatus.drawToErase) {
      _showPetHandAnim = true;
      _showErase = true;
    } else if (status == SwitchSceneStatus.eraseToDraw) {
      _showErase = false;
      control = CustomAnimationControl.PLAY_REVERSE_FROM_END;
    }
    notifyListeners();
  }

  void reset() {
    this.status = SwitchSceneStatus.none;
  }

  void startPetHandAnim() {
    _showPetHandAnim = true;
    notifyListeners();
  }

  void endPetHandAnim() {
    _showPetHandAnim = false;
    notifyListeners();
  }

  void startHintAnim() {
    control = CustomAnimationControl.PLAY;
    notifyListeners();
  }

  void endHintAnim() {
    control = CustomAnimationControl.STOP;
  }

  void startShowTip() {
    debugPrint('startShowTip');
    showEraseTip = true;
    notifyListeners();
    _timer = Timer(3.seconds, () {
      hideTip();
    });
  }

  void hideTip() {
    showEraseTip = false;
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

}
