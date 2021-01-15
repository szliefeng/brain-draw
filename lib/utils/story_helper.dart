import 'package:bestBrain/model/sp/shared_preferences.dart';

class StoryHelper {
  ///通过该剧情的所有关卡，并且已观看结局
  static void finishAllStory(String title) async {
    var spUtil = await SpUtil.instance;
    spUtil.putBool('story_finish_$title', true);
  }

  ///是否通过该剧情所有的关卡，包括观看结局
  static Future<bool> isFinishAllStory(String title) async {
    var spUtil = await SpUtil.instance;
    var isFinish = spUtil.getBool('story_finish_$title') ?? false;
    return isFinish;
  }

}
