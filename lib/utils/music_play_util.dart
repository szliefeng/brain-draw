import 'package:assets_audio_player/assets_audio_player.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';

class MusicPlayUtil {
  static final AssetsAudioPlayer _play1 = AssetsAudioPlayer();

  static final AssetsAudioPlayer play2 = AssetsAudioPlayer();

  static void playButtonMusic(BuildContext context) {
    if (Provider.of<GlobalModel>(context, listen: false).isPlayMusic) {
      _play1.open(Audio("assets/music/button.mp3"));
    }
  }

  static void playButtonMusic2(BuildContext context) {
    _play1.open(Audio("assets/music/button.mp3"));
  }

  static void playBackgroundMusic(BuildContext context) async {
    if (Provider.of<GlobalModel>(context, listen: false).isPlayMusic) {
      umengEvent(name: "play_game_music");
      play2.open(Audio("assets/music/background.mp3"),loopMode: LoopMode.single);
    }
  }

  static Future onceVibration(BuildContext context, {int time = 500}) async {
    if (await Vibration.hasVibrator() && Provider.of<GlobalModel>(context, listen: false).isVibration) {
      Vibration.vibrate(duration: time);
    }
  }
}
