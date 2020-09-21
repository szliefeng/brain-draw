import 'package:audioplayers/audio_cache.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:provider/provider.dart';
import 'package:vibration/vibration.dart';

class MusicPlayUtil {
  static AudioCache _assetsAudioPlayer1 = AudioCache();
  static AudioCache _assetsAudioPlayer2 = AudioCache();
  static AudioPlayer audioPlayer;

  static init(BuildContext context) async {
    _assetsAudioPlayer1.load("music/button.mp3");
    _assetsAudioPlayer2.load("music/background.mp3");
    audioPlayer = await playBackgroundMusic(context);
    if (!Provider.of<GlobalModel>(context, listen: false).isPlayMusic) {
      audioPlayer?.pause();
    }
  }

  static void playButtonMusic(BuildContext context) {
    if (Provider.of<GlobalModel>(context, listen: false).isPlayMusic) {
      _assetsAudioPlayer1.play("music/button.mp3", mode: PlayerMode.LOW_LATENCY);
    }
  }

  static void playButtonMusic2(BuildContext context) {
    _assetsAudioPlayer1.play("music/button.mp3", mode: PlayerMode.LOW_LATENCY);
  }

  static Future<AudioPlayer> playBackgroundMusic(BuildContext context) async {
    return await _assetsAudioPlayer2.loop("music/background.mp3");
  }

  static Future onceVibration(BuildContext context, {int time = 500}) async {
    if (await Vibration.hasVibrator() && Provider.of<GlobalModel>(context, listen: false).isVibration) {
      Vibration.vibrate(duration: time);
    }
  }

  static Future onceVibration2(BuildContext context, {int time = 500}) async {
    if (await Vibration.hasVibrator()) {
      Vibration.vibrate(duration: time);
    }
  }

  static void onResumeBackgroundMusic(BuildContext context) {
    if (Provider.of<GlobalModel>(context, listen: false).isPlayMusic) {
      audioPlayer?.resume();
    }
  }
}
