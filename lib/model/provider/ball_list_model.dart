import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';

import 'game_model/game_config.dart';

class BallListModel extends ChangeNotifier {
  PageController controller;

  int _customPass = 0;

  int get customPass => _customPass;

  BuildContext _context;

  BallListModel(this._context) {
    controller = PageController();
    initData();
  }

  void initData() async {
    var sp = await SpUtil.instance;
    _customPass = sp.getInt(SharedPreferencesKeys.ballCustomsPass) ?? 0;
    notifyListeners();

    jumpPage();
  }

  ///点击item
  void clickBallsItem(int index) {
    if (index <= _customPass) {
      umengEvent(name: "home_click_balls_item",label: "${gameBallList[index].levelId}");
      MusicPlayUtil.playButtonMusic(_context);
      PageConfig.instance.startGamePage(_context, selectLevel: index, gameMode: ballsMode);
    }
  }

  void playBall() async {
    umengEvent(name: "home_play_balls");
    var sp = await SpUtil.instance;
    var customsPass = sp.getInt(SharedPreferencesKeys.ballCustomsPass) ?? 0;
    if (customsPass >= gameBallList.length) {
      ///表示已通关
      PageConfig.instance.startGameCompletePage(_context, gameModel: ballsMode);
    } else {
      PageConfig.instance.startGamePage(_context, selectLevel: customsPass, gameMode: ballsMode);
    }
  }

  void jumpPage() {
    var page = _customPass ~/ 9;
    controller.animateToPage(page, duration: Duration(milliseconds: 10), curve: Curves.ease);
  }
}
