import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LevelListModel extends ChangeNotifier {
  int _customPass = 0;

  int get customPass => _customPass;

  List<String> _specialLevels;

  BuildContext _context;

  ScrollController controller;

  bool isGoJump = false;

  LevelListModel(this._context) {
    controller = ScrollController();
    initData(true);
  }

  void initData(bool isJump) async {
    var sp = await SpUtil.instance;
    _customPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    var remoteConfigModel = Provider.of<RemoteConfigModel>(_context, listen: false);
    _specialLevels = remoteConfigModel.rewardLevelList;

    notifyListeners();
    if (isJump) {
      jumpPosition();
    }
  }

  void jumpPosition() {
    controller.jumpTo(max(
        (((_customPass) / 3).floor().toDouble() - 1) * ((MediaQuery.of(_context).size.width - 27 - 16 - 20) / 3 + 13),
        0));
    isGoJump = true;
  }

  ///根据当前关卡位置等获取不同的item背景
  Widget getLevelItemBg(int index) {
    if (index <= _customPass) {
      //表示已解锁
      return Text(
        "${(index + 1).toString().padLeft(2, '0')}",
        style: TextStyle(fontFamily: "baloob", fontSize: 32, color: Colors.black),
      );
    } else {
      if (_specialLevels != null && _specialLevels.contains("${index + 1}")) {
        //该关卡是一个特殊关卡
        return FractionallySizedBox(
            widthFactor: 45 / 100, heightFactor: 54 / 86, child: Image.asset(R.assetsImagesLevelListReward));
      } else {
        //未解锁
        return FractionallySizedBox(
            widthFactor: 30 / 100, heightFactor: 36 / 86, child: Image.asset(R.assetsImagesLevelListBanBg));
      }
    }
  }

  void clickLevelItem(int index) async{
    if (index <= _customPass) {
      MusicPlayUtil.playButtonMusic(_context);

      int gameMode = normalMode;
      if(gameNormalList[index] is GameBallsBean){
        gameMode = ballsMode;
      }

      PageConfig.instance.startGamePage(_context, selectLevel: index, gameMode: gameMode, startGameMode: normalMode);
    }
  }
}
