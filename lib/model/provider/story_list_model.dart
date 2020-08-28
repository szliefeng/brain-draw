import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/db/provider/story_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';

class StoryListModel extends ChangeNotifier{


  BuildContext _context;

  StoryDbProvider _provider;

  List<StoryDbProvider> _storyList;

  StoryListModel(this._context) {
    initData();
  }

  void initData()async{
    _provider = StoryDbProvider();
    _storyList = await _provider.queryStoryList();

    notifyListeners();
  }

  GameProfileBean getScheduleAnimation(int index){
    var story = gameStoryList[index];

    if(_storyList == null){
      return story.profileList[0];
    }

    var firstWhere = _storyList.firstWhere((element) => element.title == story.title);
    if(firstWhere == null){
      return story.profileList[0];
    }else{
      return story.profileList[firstWhere.schedule];
    }
  }


  void clickStoryItem(int index){
    MusicPlayUtil.playButtonMusic(_context);
    PageConfig.instance.startGamePage(_context,selectLevel: index, gameStory: storyGame);
  }

}