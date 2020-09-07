import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';

class BallListModel extends ChangeNotifier {
  PageController controller;

  int _customPass = 0;

  int get customPass => _customPass;

  BuildContext _context;

  BallListModel(this._context) {
    controller = PageController();
    initData(true);
  }

  void initData(bool isJump) async {
    var sp = await SpUtil.instance;
    _customPass = sp.getInt(SharedPreferencesKeys.ballCustomsPass) ?? 0;
    notifyListeners();

    if (isJump) {
      jumpPage();
    }
  }

  ///点击item
  void clickBallsItem(int index) {
    if (index <= _customPass) {
      MusicPlayUtil.playButtonMusic(_context);
    }
  }

  void playBall() {}

  void jumpPage() {
    var page = _customPass ~/ 9;
    controller.animateToPage(page, duration: Duration(milliseconds: 200), curve: Curves.ease);
  }
}
