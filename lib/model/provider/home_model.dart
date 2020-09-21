import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';

class HomeModel extends ChangeNotifier{

  bool isShrinkageTopBar = false;

  void setShrinkageTopBar(bool b){
    this.isShrinkageTopBar = b;
    notifyListeners();
  }

  int _currentTab = 0;

  int get currentTab => _currentTab;

  void setCurrentTab(int index){
    this._currentTab = index;
    setShrinkageTopBar(false);
    // notifyListeners();
  }

  ///主线模式的初始化页数
  int initPage = 0;

  Future startPlay(BuildContext context) async {
    umengEvent(name: "click_play");
    MusicPlayUtil.playButtonMusic(context);
    var sp = await SpUtil.instance;
    int customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    debugPrint("customsPass --> $customsPass");
    if (customsPass >= gameNormalList.length) {
      ///表示已通关
      PageConfig.instance.startGameCompletePage(context);
    } else {
      PageConfig.instance.startGamePage(context);
    }
  }
  
  void startBallsPlay(BuildContext context) async{
    MusicPlayUtil.playButtonMusic(context);
    PageConfig.instance.startGamePage(context, selectLevel: 0, gameMode: ballsMode);
  }

  void startDetective(BuildContext context){
    MusicPlayUtil.playButtonMusic(context);
    PageConfig.instance.startDetectivePage(context);
  }
}