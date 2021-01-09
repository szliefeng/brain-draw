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

  ///是否更新故事关卡版本
  static Future<bool> isUpdateSequel(int code, String title) async {
    var spUtil = await SpUtil.instance;
    var oldCode = spUtil.getInt('story_version_code_$title') ?? 0;
    if (oldCode < code) {
      //表示有新的续集关卡
      return true;
    }
    return false;
  }

  ///更新故事版本code
  static void updateSequelCode(int code, String title) async {
    var spUtil = await SpUtil.instance;
    spUtil.putInt('story_version_code_$title', code);
  }


}
