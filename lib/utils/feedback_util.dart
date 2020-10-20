import 'package:bestBrain/model/sound/sound_player.dart';
import 'package:bestBrain/model/vibrate/vibrate_manager.dart';

class FeedbackUtil {
  static void click() {
    SoundPlayer.instance.playSoundPool(SoundPlayer.click);
  }

  static Future onceVibration() async {
    VibrateManager.instance.vibrate();
  }
}
