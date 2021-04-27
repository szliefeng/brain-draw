import 'package:assets_audio_player/assets_audio_player.dart';
import 'package:flutter/services.dart';
import 'package:soundpool/soundpool.dart';

class SoundPlayer {
  factory SoundPlayer() => _getInstance();

  static SoundPlayer get instance => _getInstance();

  static SoundPlayer _instance;

  static SoundPlayer _getInstance() {
    if (_instance == null) {
      _instance = SoundPlayer._internal();
    }
    return _instance;
  }

  SoundPlayer._internal();

  static const String bg = 'background.mp3';
  static const String click = 'button.mp3';
  static const String applaud3 = 'applaud3.mp3';

  static const String folderName = 'assets/music/';

  AssetsAudioPlayer _assetsAudioPlayer;

  Soundpool _soundPool;

  Map<String, int> _soundMap;
  Map<String, int> _soundMapCache = {};

  bool _isInit = false;

  bool _musicSt;
  bool _soundSt;

  //部分页面不播放背景音乐
  bool _stopMusic = false;

  void init(bool music, bool soundPool) async {
    _musicSt = music;
    _soundSt = soundPool;

    _initMusic();

   if (_musicSt) startMusic();

    await _initSoundPool();

    _isInit = true;
  }

  void _initMusic() {
    _assetsAudioPlayer = AssetsAudioPlayer()
      ..open(AssetsAudio(
        asset: bg,
        folder: folderName,
      ));
  }

  void startMusic() {
    if (!_musicSt) return;

    if (_stopMusic) return;

    if (_assetsAudioPlayer == null) return;

    if (_assetsAudioPlayer.isPlaying.value) return;

    _assetsAudioPlayer.play();
  }

  void pauseMusic() {
    if (_assetsAudioPlayer == null) return;

    if (!_assetsAudioPlayer.isPlaying.value) return;

    _assetsAudioPlayer.pause();
  }

  Future _initSoundPool() async {
    _soundPool = Soundpool(streamType: StreamType.music, maxStreams: 10);

    _soundMap = {
      bg: await _getSoundId(bg),
      click: await _getSoundId(click),
      applaud3: await _getSoundId(applaud3),
    };
  }

  Future<int> _getSoundId(String name) async {
    return await _soundPool.load(await rootBundle.load('$folderName$name'));
  }

  Future playSoundPool(String name, {bool loop = false}) async {
    if (!_isInit) return;

    if (!_soundSt) return;

    if (!_soundMap.containsKey(name)) return;

    int soundId = _soundMap[name];

    //循环 并且已经在播放了， 就不重复播放了
    if (loop && _soundMapCache.containsKey(name)) return;

    int streamId = await _soundPool.play(soundId, repeat: loop ? -1 : 0);

    if (_soundMapCache.containsKey(name)) _soundMapCache.remove(name);
    _soundMapCache.putIfAbsent(name, () => streamId);
  }

  void resumeSoundPool(String name) {
    if (!_isInit) return;

    if (!_soundSt) return;

    if (_soundMapCache.containsKey(name)) {
      _soundPool.resume(_soundMapCache[name]);
    }
  }

  void pauseSoundPool(String name) {
    if (!_isInit) return;

    if (_soundMapCache.containsKey(name)) {
      _soundPool.pause(_soundMapCache[name]);
    }
  }

  void stopSoundPool(String name) {
    if (!_isInit) return;

    if (_soundMapCache.containsKey(name)) {
      _soundPool.stop(_soundMapCache[name]);
      _soundMapCache.remove(name);
    }
  }

  void setMusicSt(bool state) {
    _musicSt = state;

    if (_musicSt) {
      startMusic();
    } else {
      pauseMusic();
    }
  }

  void setSoundSt(bool state) {
    _soundSt = state;
  }

  //部分页面不播放背景音乐
  void setStopMusicState(bool state) {
    _stopMusic = state;

    if (state) {
      pauseMusic();
    } else {
      startMusic();
    }
  }

  void dispose() {
    _assetsAudioPlayer?.stop();
    _assetsAudioPlayer?.dispose();
    _soundPool?.dispose();
  }
}
