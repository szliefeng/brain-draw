import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter_screenutil/size_extension.dart';

class StoryListModel extends ChangeNotifier {
  int _customPass = 0;

  int get customPass => _customPass;

  BuildContext _context;

  StoryDbProvider _provider;

  List<StoryDbProvider> _storyList;

  ScrollController controller;

  StoryListModel(this._context);

  void initData() async {
    debugPrint("story --> initData");
    var sp = await SpUtil.instance;
    _customPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    _provider = StoryDbProvider();
    _storyList = await _provider.queryStoryList();

    notifyListeners();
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
    FeedbackUtil.click();

    umengEvent(name: "story_list_click_index", label: "${gameStoryList[index].title}");

    var lockModeModel = Provider.of<LockModeModel>(_context,listen: false);
    if(lockModeModel.lockModeMap[gameStoryList[index].title].level < _customPass + 1) {
      var firstWhere = _storyList?.firstWhere((element) => element.title == gameStoryList[index].title,
          orElse: () => null);
      if (firstWhere == null || firstWhere.schedule == 0) {
        var gameStart = await TranslationHelper.translationTitle(_context, gameStoryList[index].startTitle);

        showTransitionAnim(_context, [gameStart], () {
          umengEvent(name: "play_game_mode", map: {"normal": "story", "type": "Home"});
          PageConfig.instance.startGamePage(_context, selectLevel: index, gameMode: storyMode);
        });
      } else {
        umengEvent(name: "play_game_mode", map: {"normal": "story", "type": "Home"});
        PageConfig.instance.startGamePage(_context, selectLevel: index, gameMode: storyMode);
      }
    }
  }

  void setScrollController(ScrollController controller) {
    this.controller = controller;
  }

  void scrollToIndex(int index) {
    controller?.jumpTo((280.tws_1_5 + 50.tws_1_5) * index);
  }
}
