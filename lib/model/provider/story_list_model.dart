import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/material.dart';

class StoryListModel extends ChangeNotifier {
  int _customPass = 0;

  int get customPass => _customPass;

  BuildContext _context;

  StoryDbProvider _provider;

  List<StoryDbProvider> _storyList;

  bool isGoJump = false;

  StoryListModel(this._context) {
    initData(true);
  }

  void initData(bool isJump) async {
    var sp = await SpUtil.instance;
    _customPass = sp.getInt(SharedPreferencesKeys.storyCustomsPass) ?? 0;

    _provider = StoryDbProvider();
    _storyList = await _provider.queryStoryList();

    notifyListeners();
  }

  bool isLockStory(int index) {
    return index <= _customPass;
  }

  GameProfileBean getScheduleAnimation(int index) {
    var story = gameStoryList[index];

    if (_storyList == null) {
      return story.profileList[0];
    }

    var firstWhere = _storyList.firstWhere((element) => element.title == story.title, orElse: () => null);
    if (firstWhere == null) {
      return story.profileList[0];
    } else {
      return story.profileList[firstWhere.schedule];
    }
  }

  void clickStoryItem(int index) async {
    MusicPlayUtil.playButtonMusic(_context);
    if (!isLockStory(index)) {
      return;
    }

    umengEvent(name: "story_list_click_index",label: "${gameStoryList[index].title}");

    var firstWhere = _storyList?.firstWhere((element) => element.title == gameStoryList[index].title,orElse: () => null);
    if (firstWhere == null || firstWhere.schedule == 0) {
      var gameStart = await TranslationHelper.translationTitle(_context, gameStoryList[index].startTitle);

      showTransitionAnim(_context, [gameStart], () {
        PageConfig.instance.startGamePage(_context, selectLevel: index, gameStory: storyGame);
      showTransitionAnim(_context, [gameStart], (){
        PageConfig.instance.startGamePage(_context,selectLevel: index, gameMode: storyMode);
      });
    } else {
      PageConfig.instance.startGamePage(_context, selectLevel: index, gameStory: storyGame);
    }else{
      PageConfig.instance.startGamePage(_context,selectLevel: index, gameMode: storyMode);
    }
  }
}
