import 'package:vibration/vibration.dart';

class VibrateManager {
  factory VibrateManager() => _getInstance();

  static VibrateManager get instance => _getInstance();

  static late VibrateManager _instance;

  static VibrateManager _getInstance() {
    if (_instance == null) {
      _instance = VibrateManager._internal();
    }
    return _instance;
  }

  VibrateManager._internal();

  bool _isVibrate = false;

  void setVibrateState(bool state) async {
    _isVibrate = state;
  }

  void vibrate({int time = 500}) {
    if (!_isVibrate) return;

    Vibration.vibrate(duration: time);
  }
}
