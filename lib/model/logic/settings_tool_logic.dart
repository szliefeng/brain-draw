import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/model/sound/sound_player.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/model/vibrate/vibrate_manager.dart';
import 'package:bestBrain/utils/feedback_util.dart';

class SettingsToolLogic {
  SettingsToolModel _model;

  SettingsToolLogic(this._model);

  Future getMusic() async {
    var sp = await SpUtil.instance;
    _model.music = sp.getBool(SharedPreferencesKeys.isPlayMusic) ?? true;
  }

  Future getVibrate() async {
    var sp = await SpUtil.instance;
    _model.vibrate = sp.getBool(SharedPreferencesKeys.isVibration) ?? false;

    VibrateManager.instance.setVibrateState(_model.vibrate);
  }

  void initSoundPlayer() {
    SoundPlayer.instance.init(_model.music, _model.music);
  }

  Future onMusic() async {
    _model.music = !_model.music;
    _model.refresh();

    umengEvent(name: "setting_play_music", label: "${_model.music}");

    SoundPlayer.instance.setMusicSt(_model.music);
    SoundPlayer.instance.setSoundSt(_model.music);

    SoundPlayer.instance.playSoundPool(SoundPlayer.click);

    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isPlayMusic, _model.music);
  }

  Future onVibrate() async {
    _model.vibrate = !_model.vibrate;
    _model.refresh();

    umengEvent(name: "setting_vibration", label: "${_model.vibrate}");

    VibrateManager.instance.setVibrateState(_model.vibrate);

    FeedbackUtil.click();
    if (_model.vibrate) FeedbackUtil.onceVibration();

    var sp = await SpUtil.instance;
    sp.putBool(SharedPreferencesKeys.isVibration, _model.vibrate);
  }
}
