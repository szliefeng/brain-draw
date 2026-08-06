import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/story_helper.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryListModel extends ChangeNotifier {
  int _customPass = 0;

  int get customPass => _customPass;

  BuildContext _context;

late   StoryDbProvider _provider;

  List<StoryDbProvider>? _storyList;

late   ScrollController controller;

  StoryListModel(this._context);

  void initData({bool init = false}) async {
    debugPrint("story --> initData");
    var sp = await SpUtil.instance;
    _customPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    _provider = StoryDbProvider();
    _storyList = await _provider.queryStoryList();

    if (init && _storyList != null) {
      for (var i = 0; i < _storyList!.length; i++) {
        var storyBean = gameStoryList[i];
        if (_storyList![i].schedule < storyBean.profileList!.length) {
          storyBean.showTag = true;
        }
      }
    }
    notifyListeners();
  }

  GameProfileBean getScheduleAnimation(int index) {
    var story = gameStoryList[index];
    var schedule = getSchedule(index);
    if (schedule >= story.profileList!.length) {
      schedule = story.profileList!.length - 1;
    }
    return story.profileList![schedule];
  }

  int getSchedule(int index) {
    if (_storyList == null) {
      return 0;
    }
    var story = gameStoryList[index];

    StoryDbProvider? firstWhere;
    for (final element in _storyList!) {
      if (element.title == story.title) {
        firstWhere = element;
        break;
      }
    }
    if (firstWhere == null) {
      return 0;
    } else {
      return firstWhere.schedule;
    }
  }

  void clickStoryItem(int index) async {
    FeedbackUtil.click();
    umengEvent(name: "story_list_click_index", label: "${gameStoryList[index].title}");

    var storyBean = gameStoryList[index];
    storyBean.showTag = false;

    var lockModeModel = Provider.of<LockModeModel>(_context, listen: false);
    if (lockModeModel.lockModeMap[storyBean.title]!.level < _customPass + 1) {
      var firstWhere = _storyList?.where((element) => element.title == gameStoryList[index].title).toList();
      var matched = firstWhere == null || firstWhere.isEmpty ? null : firstWhere.first;
      if (matched == null || matched.schedule == 0) {
        var gameStart = await TranslationHelper.translationTitle(_context, gameStoryList[index].startTitle!);

        showTransitionAnim(_context, [gameStart], () {
          umengEvent(name: "play_game_mode", map: {"normal": "story", "type": "Home"});
          PageConfig.instance.startGamePage(_context, selectLevel: index, gameMode: storyMode);
        });
      } else if (matched.schedule >= storyBean.profileList!.length) {
        /// 表示当前已完成所有关卡
        if (storyBean!.isStoryOver == true) {
          if (storyBean.endImages == null) {
            PageConfig.instance.startStoryEndPage(_context, index, page: 2, replace: false);
          } else {
            /// 故事已完结,判断是否看过结尾
            final isFinish = await StoryHelper.isFinishAllStory(storyBean.title!);
            if (isFinish) {
              PageConfig.instance.startStoryEndPage(_context, index, page: 4, replace: false);
            } else {
              PageConfig.instance.startStoryEndPage(_context, index, page: 3, replace: false);
            }
          }
        } else {
          /// 故事未完结，有续集
          PageConfig.instance.startStoryEndPage(_context, index, page: 2, replace: false);
        }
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
