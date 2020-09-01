import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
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
    _specialLevels = remoteConfigModel.configLevels;

    notifyListeners();
    if(isJump){
      jumpPosition();
    }
  }

  void jumpPosition(){
    controller.jumpTo(max((((_customPass) / 2).floor().toDouble() - 1) * ((MediaQuery.of(_context).size.width - 29 - 23 - 12) / 2 + 18),0));
    isGoJump = true;
  }

  ///根据当前关卡位置等获取不同的item背景
  String getLevelItemBg(int index) {
    if (index < _customPass) {
      //表示已解锁
      return R.assetsImagesLevelListLock;
    } else if (index == _customPass) {
      //待开启的关卡
      return R.assetsImagesLevelListStay;
    } else {
      if (_specialLevels !=null && _specialLevels.contains("${index + 1}")) {
        //该关卡是一个特殊关卡
        return R.assetsImagesLevelListReward;
      } else {
        //未解锁
        return R.assetsImagesLevelListBanBg;
      }
    }
  }

  void clickLevelItem(int index){
    if (index <= _customPass) {
      MusicPlayUtil.playButtonMusic(_context);
      PageConfig.instance.startGamePage(_context, selectLevel: index);
    }
  }


}
