// DO NOT EDIT. This is code generated via package:intl/generate_localized.dart
// This is a library that provides messages for a zh locale. All the
// messages from the main program should be duplicated here with the same
// function name.

// Ignore issues from commonly used lints in this file.
// ignore_for_file:unnecessary_brace_in_string_interps, unnecessary_new
// ignore_for_file:prefer_single_quotes,comment_references, directives_ordering
// ignore_for_file:annotate_overrides,prefer_generic_function_type_aliases
// ignore_for_file:unused_import, file_names, avoid_escaping_inner_quotes
// ignore_for_file:unnecessary_string_interpolations, unnecessary_string_escapes

import 'package:intl/intl.dart';
import 'package:intl/message_lookup_by_library.dart';

final messages = new MessageLookup();

typedef String MessageIfAbsent(String messageStr, List<dynamic> args);

class MessageLookup extends MessageLookupByLibrary {
  String get localeName => 'zh';

  static String m0(count) => "跳过这个关卡需要${count}个道具";

  static String m1(taskName) => "${taskName} 任务完成";

  static String m2(level) => "${level}关后";

  static String m3(count) => "今天还剩${count}次";

  static String m4(app_name, permission_name) =>
      "在手机设置里找到 \"${app_name}\" 并且打开 ${permission_name}";

  static String m5(permission_name) => "该功能需要使用 ${permission_name}";

  static String m6(level) => "关卡 ${level}";

  static String m7(level) => "它可以在${level}个级别之后长出来！让宠物长大";

  static String m8(level) => "${level}级解锁";

  static String m9(price) => "3天免费, 然后${price}/1年,你可以\n任何时间取消订阅.";

  static String m10(level) => "主场景${level}级后去挑战";

  static String m11(level) => "${level}关";

  static String m12(level) => "${level}级";

  static String m13(level) => "请先将场景升级到${level}级";

  static String m14(level) => "需要场景${level}级，我才回去";

  static String m15(level) => "它可以在${level}个级别后长出来！";

  static String m16(index) => "${index} 天";

  static String m17(mode) => "开始${mode}模式";

  static String m18(price) => "1个月 ${price}";

  static String m19(price) => "3天免费, 之后1月 ${price}";

  static String m20(price) => "${price}";

  static String m21(price) => "1周 ${price}";

  static String m22(price) => "3天免费, 然后每周 ${price}";

  static String m23(price) => "1年 ${price}";

  static String m24(price) => "3天免费, 之后1年 ${price}";

  static String m25(label) => "您打败了${label}的用户!";

  final messages = _notInlinedMessages(_notInlinedMessages);
  static Map<String, Function> _notInlinedMessages(_) => <String, Function>{
    "GoAndHaveALook": MessageLookupByLibrary.simpleMessage("快去看看吧！"),
    "HowIsThatPossible": MessageLookupByLibrary.simpleMessage("可能错误了"),
    "OK": MessageLookupByLibrary.simpleMessage("好的"),
    "PoorLittle": MessageLookupByLibrary.simpleMessage("可能还差一点点"),
    "Remove_Ads_Discount": MessageLookupByLibrary.simpleMessage("去除广告"),
    "Success": MessageLookupByLibrary.simpleMessage("成功"),
    "Takes1PropsToSkipLevel": m0,
    "TaskToComplete": m1,
    "Unlocked": MessageLookupByLibrary.simpleMessage("已解锁"),
    "ad_not_ready": MessageLookupByLibrary.simpleMessage("广告还没准备好"),
    "afterLevels": m2,
    "almostRight": MessageLookupByLibrary.simpleMessage("可能快接近了"),
    "already_owned": MessageLookupByLibrary.simpleMessage("已经拥有"),
    "and_an_additional": MessageLookupByLibrary.simpleMessage("，以及其他"),
    "answer": MessageLookupByLibrary.simpleMessage("答案"),
    "answers_draw_by_other_users": MessageLookupByLibrary.simpleMessage(
      "其他用户画的答案",
    ),
    "app_name": MessageLookupByLibrary.simpleMessage("Brain Draw"),
    "apprentice": MessageLookupByLibrary.simpleMessage("学徒"),
    "area_limit": MessageLookupByLibrary.simpleMessage("答案限制区域"),
    "area_not_limit": MessageLookupByLibrary.simpleMessage("答案不限制区域"),
    "arrest": MessageLookupByLibrary.simpleMessage("逮捕"),
    "baby": MessageLookupByLibrary.simpleMessage("宝宝"),
    "bachelor": MessageLookupByLibrary.simpleMessage("学士"),
    "backHome": MessageLookupByLibrary.simpleMessage("回到主页"),
    "ball": MessageLookupByLibrary.simpleMessage("球"),
    "bingo": MessageLookupByLibrary.simpleMessage("答对了!"),
    "buy": MessageLookupByLibrary.simpleMessage("买"),
    "buyBroom": MessageLookupByLibrary.simpleMessage("买扫把"),
    "buyGroceries": MessageLookupByLibrary.simpleMessage("买生活用品"),
    "canPassABarrier": MessageLookupByLibrary.simpleMessage("部分即可过关"),
    "cant_wear": MessageLookupByLibrary.simpleMessage("不能穿"),
    "cartoon": MessageLookupByLibrary.simpleMessage("卡通"),
    "challenge": MessageLookupByLibrary.simpleMessage("挑战"),
    "cleanTheBathtub": MessageLookupByLibrary.simpleMessage("清洗浴缸"),
    "cleanUp": MessageLookupByLibrary.simpleMessage("打扫卫生"),
    "clear": MessageLookupByLibrary.simpleMessage("清除"),
    "cleared": MessageLookupByLibrary.simpleMessage("完成"),
    "close": MessageLookupByLibrary.simpleMessage("关闭"),
    "connect_store_error_android": MessageLookupByLibrary.simpleMessage(
      "无法连接到Google Play商店",
    ),
    "connect_store_error_ios": MessageLookupByLibrary.simpleMessage(
      "无法连接iTunes商店",
    ),
    "continueToPlay": MessageLookupByLibrary.simpleMessage("继续游戏"),
    "cookAMeal": MessageLookupByLibrary.simpleMessage("做饭"),
    "correctButWrongLocation": MessageLookupByLibrary.simpleMessage(
      "正确，但是位置错误!",
    ),
    "countTimesLeftToday": m3,
    "deficiency": MessageLookupByLibrary.simpleMessage("缺失"),
    "detective": MessageLookupByLibrary.simpleMessage("大侦探"),
    "detective_desc_10_1": MessageLookupByLibrary.simpleMessage("那人穿着黑色服饰"),
    "detective_desc_10_2": MessageLookupByLibrary.simpleMessage("一头短发"),
    "detective_desc_10_3": MessageLookupByLibrary.simpleMessage("牙齿很特别"),
    "detective_desc_11_1": MessageLookupByLibrary.simpleMessage("那人戴着一顶西式帽子"),
    "detective_desc_11_2": MessageLookupByLibrary.simpleMessage("穿着蓝色的衣服"),
    "detective_desc_11_3": MessageLookupByLibrary.simpleMessage("围着一条黄色的围巾"),
    "detective_desc_12_1": MessageLookupByLibrary.simpleMessage("罪犯长着一嘴山羊胡"),
    "detective_desc_12_2": MessageLookupByLibrary.simpleMessage("穿棕色的夹克"),
    "detective_desc_12_3": MessageLookupByLibrary.simpleMessage("看起来很斯文"),
    "detective_desc_13_1": MessageLookupByLibrary.simpleMessage("歹徒扎着一头长发"),
    "detective_desc_13_2": MessageLookupByLibrary.simpleMessage("穿着漂亮的短裙"),
    "detective_desc_13_3": MessageLookupByLibrary.simpleMessage("穿着很高的高跟鞋"),
    "detective_desc_14_1": MessageLookupByLibrary.simpleMessage("袭击者戴着休闲帽"),
    "detective_desc_14_2": MessageLookupByLibrary.simpleMessage("看起来很凶"),
    "detective_desc_14_3": MessageLookupByLibrary.simpleMessage("一身绿色的衣服"),
    "detective_desc_15_1": MessageLookupByLibrary.simpleMessage("罪犯穿着绿色服饰"),
    "detective_desc_15_2": MessageLookupByLibrary.simpleMessage("看不到罪犯的脸"),
    "detective_desc_15_3": MessageLookupByLibrary.simpleMessage("戴着方形的眼镜"),
    "detective_desc_16_1": MessageLookupByLibrary.simpleMessage("劫匪戴着一条丝巾"),
    "detective_desc_16_2": MessageLookupByLibrary.simpleMessage("穿着红色的衣服"),
    "detective_desc_17_1": MessageLookupByLibrary.simpleMessage("那人穿着吊带夏装"),
    "detective_desc_17_2": MessageLookupByLibrary.simpleMessage("嘴角漏出微笑"),
    "detective_desc_17_3": MessageLookupByLibrary.simpleMessage("戴着漂亮的蝴蝶结帽子"),
    "detective_desc_18_1": MessageLookupByLibrary.simpleMessage("那个疯子穿着条纹上衣"),
    "detective_desc_18_2": MessageLookupByLibrary.simpleMessage("戴着口罩"),
    "detective_desc_18_3": MessageLookupByLibrary.simpleMessage("一头浓密的爆炸头"),
    "detective_desc_19_1": MessageLookupByLibrary.simpleMessage("罪犯看起来不是很开心"),
    "detective_desc_19_2": MessageLookupByLibrary.simpleMessage("一头中分发型"),
    "detective_desc_19_3": MessageLookupByLibrary.simpleMessage("穿着轻便的卫衣"),
    "detective_desc_1_1": MessageLookupByLibrary.simpleMessage(
      "他穿着一件条纹T恤（下面画一件条纹T恤）",
    ),
    "detective_desc_1_2": MessageLookupByLibrary.simpleMessage(
      "他还戴着蓝色眼镜！（下面画眼镜）",
    ),
    "detective_desc_20_1": MessageLookupByLibrary.simpleMessage("凶手穿着灰色或绿色的卫衣"),
    "detective_desc_20_2": MessageLookupByLibrary.simpleMessage("他很多毛发"),
    "detective_desc_20_3": MessageLookupByLibrary.simpleMessage("皮肤很黑很黑"),
    "detective_desc_2_1": MessageLookupByLibrary.simpleMessage("他看起来很高"),
    "detective_desc_2_2": MessageLookupByLibrary.simpleMessage("并且一头莫西干金发"),
    "detective_desc_2_3": MessageLookupByLibrary.simpleMessage("穿着黑色夹克"),
    "detective_desc_3_1": MessageLookupByLibrary.simpleMessage("那人皮肤很黑"),
    "detective_desc_3_2": MessageLookupByLibrary.simpleMessage("那人还戴着棕色帽子"),
    "detective_desc_4_1": MessageLookupByLibrary.simpleMessage("伪装者打了领结"),
    "detective_desc_4_2": MessageLookupByLibrary.simpleMessage("穿着棕色的皮鞋"),
    "detective_desc_4_3": MessageLookupByLibrary.simpleMessage("黄色的衬衫"),
    "detective_desc_5_1": MessageLookupByLibrary.simpleMessage("她长头发"),
    "detective_desc_5_2": MessageLookupByLibrary.simpleMessage("她还带着黄色的眼镜"),
    "detective_desc_5_3": MessageLookupByLibrary.simpleMessage("穿着黑色小短裙"),
    "detective_desc_6_1": MessageLookupByLibrary.simpleMessage("劫匪穿着条纹衣服"),
    "detective_desc_6_2": MessageLookupByLibrary.simpleMessage("劫匪围着围巾"),
    "detective_desc_6_3": MessageLookupByLibrary.simpleMessage("个子比较矮"),
    "detective_desc_7_1": MessageLookupByLibrary.simpleMessage("强盗游泳过河"),
    "detective_desc_7_2": MessageLookupByLibrary.simpleMessage("强盗穿着一件棕色大衣"),
    "detective_desc_7_3": MessageLookupByLibrary.simpleMessage("以及长着八字胡"),
    "detective_desc_8_1": MessageLookupByLibrary.simpleMessage(
      "我想那人可能穿着蓝色或绿色的上衣",
    ),
    "detective_desc_8_2": MessageLookupByLibrary.simpleMessage("脸上长着雀斑"),
    "detective_desc_8_3": MessageLookupByLibrary.simpleMessage("戴着一副眼镜"),
    "detective_desc_9_1": MessageLookupByLibrary.simpleMessage("恶徒遮住了脖子"),
    "detective_desc_9_2": MessageLookupByLibrary.simpleMessage("皮肤是黑色的"),
    "detective_desc_9_3": MessageLookupByLibrary.simpleMessage("耳朵好像塞有东西"),
    "detective_title_1": MessageLookupByLibrary.simpleMessage("教程"),
    "detective_title_10": MessageLookupByLibrary.simpleMessage("干瘪的尸体"),
    "detective_title_11": MessageLookupByLibrary.simpleMessage("凶狠的路人"),
    "detective_title_12": MessageLookupByLibrary.simpleMessage("银行枪战"),
    "detective_title_13": MessageLookupByLibrary.simpleMessage("迷人歹徒"),
    "detective_title_14": MessageLookupByLibrary.simpleMessage("电影院斗殴"),
    "detective_title_15": MessageLookupByLibrary.simpleMessage("狡猾的店员"),
    "detective_title_16": MessageLookupByLibrary.simpleMessage("失窃的丝巾"),
    "detective_title_17": MessageLookupByLibrary.simpleMessage("凶狠的邻居"),
    "detective_title_18": MessageLookupByLibrary.simpleMessage("炸弹爱好者"),
    "detective_title_19": MessageLookupByLibrary.simpleMessage("紧张的罪犯"),
    "detective_title_2": MessageLookupByLibrary.simpleMessage("洋娃娃小偷"),
    "detective_title_20": MessageLookupByLibrary.simpleMessage("情人节谋杀案"),
    "detective_title_3": MessageLookupByLibrary.simpleMessage("古董骗子"),
    "detective_title_4": MessageLookupByLibrary.simpleMessage("凶狠的伪装者"),
    "detective_title_5": MessageLookupByLibrary.simpleMessage("性感的诈骗犯"),
    "detective_title_6": MessageLookupByLibrary.simpleMessage("玩具小偷案"),
    "detective_title_7": MessageLookupByLibrary.simpleMessage("游泳强盗"),
    "detective_title_8": MessageLookupByLibrary.simpleMessage("内衣强盗"),
    "detective_title_9": MessageLookupByLibrary.simpleMessage("缺德恶徒"),
    "developing": MessageLookupByLibrary.simpleMessage("开发"),
    "dialog_permission_content": m4,
    "dialog_permission_not_now": MessageLookupByLibrary.simpleMessage("不是现在"),
    "dialog_permission_open_settings": MessageLookupByLibrary.simpleMessage(
      "打开设置",
    ),
    "dialog_permission_title": m5,
    "doYouLikeStoriesLikeThisWeNeedToDo": MessageLookupByLibrary.simpleMessage(
      "我们需要续集吗？",
    ),
    "doYouWantToCheckTheEnding": MessageLookupByLibrary.simpleMessage(
      "你要看结局吗？",
    ),
    "done": MessageLookupByLibrary.simpleMessage("完成"),
    "double_pop_tip": MessageLookupByLibrary.simpleMessage("请再一次退出应用"),
    "draw": MessageLookupByLibrary.simpleMessage("画"),
    "drawIt": MessageLookupByLibrary.simpleMessage("画出"),
    "drawTheAnswer": MessageLookupByLibrary.simpleMessage("画出答案"),
    "drawTheSuspect": MessageLookupByLibrary.simpleMessage("画出嫌疑人"),
    "duckGrade": MessageLookupByLibrary.simpleMessage("鸭子等级"),
    "duck_is_back_to_help_you": MessageLookupByLibrary.simpleMessage(
      "鸭鸭重新回来帮你啦",
    ),
    "egg_broken_no": MessageLookupByLibrary.simpleMessage("残忍拒绝"),
    "equipment": MessageLookupByLibrary.simpleMessage("装备"),
    "equipped": MessageLookupByLibrary.simpleMessage("已装备"),
    "eraseTheAnswer": MessageLookupByLibrary.simpleMessage("擦除答案"),
    "escape_from_the_castle": MessageLookupByLibrary.simpleMessage("逃出古堡"),
    "everyTimeYouPassALevelYouCanSaveA": MessageLookupByLibrary.simpleMessage(
      "每次通过一个关卡,您就可以获得一只小鸭子.",
    ),
    "everyTimeYouPassALevelYouWillGet5": MessageLookupByLibrary.simpleMessage(
      "每次通过一个关卡，您将获得5金币",
    ),
    "exitGame": MessageLookupByLibrary.simpleMessage("退出游戏"),
    "facebook": MessageLookupByLibrary.simpleMessage("Facebook"),
    "familyTasks": MessageLookupByLibrary.simpleMessage("家庭任务"),
    "findClothes": MessageLookupByLibrary.simpleMessage("找衣服"),
    "fullLevel": MessageLookupByLibrary.simpleMessage("满级"),
    "furtherAwayFromTheAnswer": MessageLookupByLibrary.simpleMessage(
      "可能你离答案越来越远了",
    ),
    "game_clear": MessageLookupByLibrary.simpleMessage("清除"),
    "game_complete_stay_tuned": MessageLookupByLibrary.simpleMessage(
      "“正在开发更多令人兴奋的内容，\n敬请期待”",
    ),
    "game_hint": MessageLookupByLibrary.simpleMessage("提示"),
    "game_level": m6,
    "game_setting_quiet": MessageLookupByLibrary.simpleMessage("安静"),
    "get": MessageLookupByLibrary.simpleMessage("获得"),
    "go": MessageLookupByLibrary.simpleMessage("开始"),
    "goPlay": MessageLookupByLibrary.simpleMessage("去玩"),
    "goToLookNewPet": MessageLookupByLibrary.simpleMessage("小鸭子救回来了一只，来看看吧."),
    "go_see": MessageLookupByLibrary.simpleMessage("去看看"),
    "got_the_wrong_man": MessageLookupByLibrary.simpleMessage("抓错人了！"),
    "guideTheDucklingExercise": MessageLookupByLibrary.simpleMessage("指导小鸭鸭运动"),
    "guideTheDucklingToLearn": MessageLookupByLibrary.simpleMessage("指导小鸭鸭学习"),
    "guilty": MessageLookupByLibrary.simpleMessage("有罪"),
    "helpPeopleTattoo": MessageLookupByLibrary.simpleMessage("帮助人们纹身"),
    "help_litter_sister": MessageLookupByLibrary.simpleMessage("救救小姐姐"),
    "help_me_upgrade_my_home": MessageLookupByLibrary.simpleMessage(
      "帮我升级一下我家？",
    ),
    "home_tutorial_step1": MessageLookupByLibrary.simpleMessage("您的宠物会在这里孵化！"),
    "home_tutorial_step2": MessageLookupByLibrary.simpleMessage("可以玩两种不同的模式"),
    "home_tutorial_step3": MessageLookupByLibrary.simpleMessage("现在就加入游戏吧！"),
    "iCan": MessageLookupByLibrary.simpleMessage("我可以!"),
    "iCanHelpYouAfterBirth": MessageLookupByLibrary.simpleMessage("我出生后可以帮您哦"),
    "iDontUnderstandPleaseClearIt": MessageLookupByLibrary.simpleMessage(
      "有点乱,清空一下吧",
    ),
    "iHavePassedTheLevelSeeWhoIsSmarter": MessageLookupByLibrary.simpleMessage(
      "我已经通过了,你能通过吗?",
    ),
    "im_back_after_upgrading": MessageLookupByLibrary.simpleMessage("升级了我才回来"),
    "instagram": MessageLookupByLibrary.simpleMessage("Instagram"),
    "invitationLetter": MessageLookupByLibrary.simpleMessage("邀请函"),
    "is_unlocked_you_want_to_play_it": MessageLookupByLibrary.simpleMessage(
      "已解锁，您想玩吗？",
    ),
    "it_can_grow_out_after": m7,
    "justDrawMissing": MessageLookupByLibrary.simpleMessage("画出缺失（标红）部分即可过关！"),
    "juvenile": MessageLookupByLibrary.simpleMessage("少年"),
    "kid": MessageLookupByLibrary.simpleMessage("小鬼"),
    "letThemTogether": MessageLookupByLibrary.simpleMessage("让他们在一起"),
    "level": MessageLookupByLibrary.simpleMessage("关卡"),
    "levelUnlocked": m8,
    "loading": MessageLookupByLibrary.simpleMessage("加载中..."),
    "lock_tip": m9,
    "mainLine": MessageLookupByLibrary.simpleMessage("主线"),
    "mainSceneLevelLevelsCanBeChallenged": m10,
    "mainSceneNotEnough": MessageLookupByLibrary.simpleMessage("主场景等级不够哦"),
    "mastersDegree": MessageLookupByLibrary.simpleMessage("硕士"),
    "multiplayerMode": MessageLookupByLibrary.simpleMessage("多人游戏模式"),
    "need": MessageLookupByLibrary.simpleMessage("需要"),
    "needBoth": MessageLookupByLibrary.simpleMessage("同时需要"),
    "neither": MessageLookupByLibrary.simpleMessage("不需要"),
    "network_error": MessageLookupByLibrary.simpleMessage("网络不可用"),
    "new_mode_challenge": MessageLookupByLibrary.simpleMessage("新模式挑战"),
    "next": MessageLookupByLibrary.simpleMessage("下一关"),
    "next_2": MessageLookupByLibrary.simpleMessage("下一个"),
    "next_case": MessageLookupByLibrary.simpleMessage("下一个案件"),
    "no": MessageLookupByLibrary.simpleMessage("不是"),
    "noAds": MessageLookupByLibrary.simpleMessage("去除广告"),
    "noMoreTips": MessageLookupByLibrary.simpleMessage("没有更多的提示！"),
    "no_ad_tip": MessageLookupByLibrary.simpleMessage("广告不可用，请检查网络后再试一次"),
    "no_lock_eligible": MessageLookupByLibrary.simpleMessage("您当前还没有达到解锁的条件"),
    "no_task": MessageLookupByLibrary.simpleMessage("没有案件"),
    "no_task_desc": MessageLookupByLibrary.simpleMessage(
      "“正在开发更多令人兴奋的内容，敬请期待”",
    ),
    "notEnoughCoins": MessageLookupByLibrary.simpleMessage("金币不足"),
    "not_enough_gold": MessageLookupByLibrary.simpleMessage("金币不足，请去玩游戏！"),
    "notification_more_levels": MessageLookupByLibrary.simpleMessage(
      "个关卡，宠物就会出生",
    ),
    "notification_pass": MessageLookupByLibrary.simpleMessage("再通过"),
    "notification_pets": MessageLookupByLibrary.simpleMessage("宠物有很多服饰，去看看"),
    "noviceTips": MessageLookupByLibrary.simpleMessage("新手提示"),
    "nowYouNeedToGuessWhatToDraw": MessageLookupByLibrary.simpleMessage(
      "现在您需要猜测要画什么!",
    ),
    "numberPass": m11,
    "number_levels": m12,
    "of_gold_coins": MessageLookupByLibrary.simpleMessage("将赠送金币"),
    "open": MessageLookupByLibrary.simpleMessage("打开"),
    "organizeADuckDinner": MessageLookupByLibrary.simpleMessage("组织鸭子聚餐"),
    "organizeDuckGames": MessageLookupByLibrary.simpleMessage("举办鸭子运动会"),
    "organizeDuckTour": MessageLookupByLibrary.simpleMessage("组织鸭子旅游"),
    "others": MessageLookupByLibrary.simpleMessage("其他"),
    "packClothes": MessageLookupByLibrary.simpleMessage("收拾衣服"),
    "painting": MessageLookupByLibrary.simpleMessage("绘画"),
    "passAll": MessageLookupByLibrary.simpleMessage("全部通过"),
    "pass_level_new_clothes_tip_after": MessageLookupByLibrary.simpleMessage(
      "我就有新衣服啦",
    ),
    "pass_level_new_clothes_tip_before": MessageLookupByLibrary.simpleMessage(
      "再过",
    ),
    "permission_camera": MessageLookupByLibrary.simpleMessage("相机"),
    "permission_photos": MessageLookupByLibrary.simpleMessage("相册"),
    "permission_storage": MessageLookupByLibrary.simpleMessage("存储"),
    "person_life": MessageLookupByLibrary.simpleMessage("人的一生"),
    "pet": MessageLookupByLibrary.simpleMessage("宠物"),
    "petClothesGuideTip": MessageLookupByLibrary.simpleMessage("在这里你可以给宠物换衣服"),
    "petLevel": MessageLookupByLibrary.simpleMessage("宠物关卡"),
    "petSpeak1": MessageLookupByLibrary.simpleMessage("帮我装扮下，可以吗？"),
    "petSpeak2": MessageLookupByLibrary.simpleMessage("我要美美哒。"),
    "petSpeak3": MessageLookupByLibrary.simpleMessage("哼，你去看看我窝。"),
    "petSpeak4": MessageLookupByLibrary.simpleMessage("我可爱吗？"),
    "petSpeak5": MessageLookupByLibrary.simpleMessage("我不喜欢变成烧鸭"),
    "petUpgradeGuideText": MessageLookupByLibrary.simpleMessage("可以在这里升级背景"),
    "petUpgradeNoComplete": MessageLookupByLibrary.simpleMessage("请让宠物先出生,"),
    "pet_challenge_lock_tip": m13,
    "pet_continue": MessageLookupByLibrary.simpleMessage("您想继续挑战吗？"),
    "pet_duck": MessageLookupByLibrary.simpleMessage("宠物鸭"),
    "pet_leaving_comeback": m14,
    "pet_level": MessageLookupByLibrary.simpleMessage("宠物关卡"),
    "pet_level_progress": m15,
    "pet_welcome1": MessageLookupByLibrary.simpleMessage("我正在想你去了哪里了"),
    "pet_welcome2": MessageLookupByLibrary.simpleMessage("你怎么那么久没回来"),
    "pet_welcome3": MessageLookupByLibrary.simpleMessage("欢迎回来，要做的事情很多"),
    "phd": MessageLookupByLibrary.simpleMessage("博士"),
    "play": MessageLookupByLibrary.simpleMessage("玩"),
    "playAgain": MessageLookupByLibrary.simpleMessage("再玩一次"),
    "pleaseUnlockThePreviousItemFirst": MessageLookupByLibrary.simpleMessage(
      "请先解锁上一个道具",
    ),
    "pleaseWait": MessageLookupByLibrary.simpleMessage("加载中..."),
    "postdoc": MessageLookupByLibrary.simpleMessage("博士后"),
    "princeEndTitle": MessageLookupByLibrary.simpleMessage("公主和王子幸福地生活在一起。"),
    "privacy": MessageLookupByLibrary.simpleMessage("隐私政策"),
    "professor": MessageLookupByLibrary.simpleMessage("教授"),
    "prompt": MessageLookupByLibrary.simpleMessage("提示"),
    "query_store_error_android": MessageLookupByLibrary.simpleMessage(
      "查询失败, 请先登录Google Play商店.",
    ),
    "query_store_error_ios": MessageLookupByLibrary.simpleMessage(
      "查询失败，请先登录iTunes商店。",
    ),
    "ratingGoNow": MessageLookupByLibrary.simpleMessage("现在就去"),
    "rating_dialog_text": MessageLookupByLibrary.simpleMessage(
      "如果您喜欢我们的应用程序，\n请花点时间对其进行评分。",
    ),
    "receive": MessageLookupByLibrary.simpleMessage("领取"),
    "removeSomeOfTheSparkle": MessageLookupByLibrary.simpleMessage(
      "Remove some of the sparkle",
    ),
    "remove_ads": MessageLookupByLibrary.simpleMessage("去除广告"),
    "rescueBabyDuck": MessageLookupByLibrary.simpleMessage("营救小鸭子"),
    "rescue_princess": MessageLookupByLibrary.simpleMessage("救援公主"),
    "restart": MessageLookupByLibrary.simpleMessage("重新开始"),
    "restore_error": MessageLookupByLibrary.simpleMessage("没有发现新的购买"),
    "restore_purchase": MessageLookupByLibrary.simpleMessage("恢复购买"),
    "restore_success": MessageLookupByLibrary.simpleMessage("恢复购买成功"),
    "reward_dialog_return": MessageLookupByLibrary.simpleMessage("返回"),
    "reward_of_gold": MessageLookupByLibrary.simpleMessage("奖励免费金币"),
    "santaClausIsInTroubleHelpHim": MessageLookupByLibrary.simpleMessage(
      "圣诞老人有麻烦了，救救他!!!",
    ),
    "saveMyChild": MessageLookupByLibrary.simpleMessage("救救我的孩子!!!"),
    "seeEnding": MessageLookupByLibrary.simpleMessage("看结局"),
    "see_pet_tip": MessageLookupByLibrary.simpleMessage("您的蛋蛋即将孵化，快来看看。"),
    "setting_feedback": MessageLookupByLibrary.simpleMessage("反馈"),
    "setting_language": MessageLookupByLibrary.simpleMessage("语言"),
    "setting_music": MessageLookupByLibrary.simpleMessage("音乐"),
    "setting_rating": MessageLookupByLibrary.simpleMessage("评分"),
    "setting_set_up": MessageLookupByLibrary.simpleMessage("设置"),
    "setting_vibration": MessageLookupByLibrary.simpleMessage("振动"),
    "share": MessageLookupByLibrary.simpleMessage("分享"),
    "shop_tip_android": MessageLookupByLibrary.simpleMessage(
      "* 订阅用户可以无限制地访问服务. \n* 付款将在购买确认后记入Google Play账户. \n* 订阅将在当前订阅期结束前24小时内自动更新. \n* 你可以在Google Play账户设置中管理和取消订阅 \n* 订阅可以管理和自动更新可以关闭通过进入用户的帐户设置后购买. \n* 免费试用期内任何未使用的部分，如果提供，将在用户购买该出版物的订阅时被没收.",
    ),
    "shop_tip_ios": MessageLookupByLibrary.simpleMessage(
      "* 订阅用户可以无限制地访问服务. \n* 购买确认后，付款将被记入iTunes账户. \n* 订阅将在当前订阅期结束前24小时内自动更新. \n* 你可以在App Store账户设置中管理和取消订阅 \n* 订阅可以管理和自动更新可以关闭通过进入用户的帐户设置后购买. \n* 免费试用期内任何未使用的部分，如果提供，将在用户购买该出版物的订阅时被没收.",
    ),
    "signIn": MessageLookupByLibrary.simpleMessage("签到"),
    "signInIndexDay": m16,
    "skip": MessageLookupByLibrary.simpleMessage("跳过"),
    "sometimesImRightAndSometimesImWrong": MessageLookupByLibrary.simpleMessage(
      "有时候我是对的，有时候我是错的",
    ),
    "specialTask": MessageLookupByLibrary.simpleMessage("特殊任务"),
    "special_gameplay": MessageLookupByLibrary.simpleMessage("特殊游戏"),
    "special_level": MessageLookupByLibrary.simpleMessage("特殊关卡"),
    "splash_bottom_text": MessageLookupByLibrary.simpleMessage("你将用脑洞打开世界."),
    "start": MessageLookupByLibrary.simpleMessage("开始"),
    "startAgain": MessageLookupByLibrary.simpleMessage("重新开始"),
    "startMode": m17,
    "store": MessageLookupByLibrary.simpleMessage("商店"),
    "story": MessageLookupByLibrary.simpleMessage("故事"),
    "storyMode": MessageLookupByLibrary.simpleMessage("故事模式"),
    "story_mode": MessageLookupByLibrary.simpleMessage("故事模式"),
    "successfully": MessageLookupByLibrary.simpleMessage("保存成功"),
    "superman": MessageLookupByLibrary.simpleMessage("超人"),
    "survivalonadesertedisland": MessageLookupByLibrary.simpleMessage("荒岛求生"),
    "tab_lock_unknown": MessageLookupByLibrary.simpleMessage("未知"),
    "talent": MessageLookupByLibrary.simpleMessage("达人"),
    "task": MessageLookupByLibrary.simpleMessage("案件"),
    "terms": MessageLookupByLibrary.simpleMessage("服务条款"),
    "thankYouVeryMuch": MessageLookupByLibrary.simpleMessage("非常感谢你"),
    "thank_you_for_saving_me": MessageLookupByLibrary.simpleMessage("谢谢你救了我！"),
    "thanksAdvice": MessageLookupByLibrary.simpleMessage("感谢您的选择，我们已收到了您的建议"),
    "theChildWantsToSetOffFirecrackersAndHelpHer":
        MessageLookupByLibrary.simpleMessage("孩子想放鞭炮，帮助她!!! "),
    "the_conversion": MessageLookupByLibrary.simpleMessage("金币的兑换率为"),
    "thereAreMultipleAnswersListOnlyOne": MessageLookupByLibrary.simpleMessage(
      "有多个答案，仅列出一个",
    ),
    "there_are": MessageLookupByLibrary.simpleMessage("还需要"),
    "thisIsALimitedTimeLevel": MessageLookupByLibrary.simpleMessage("这是一个限时关卡"),
    "thisReward": MessageLookupByLibrary.simpleMessage("奖励："),
    "timeOutChangeNewLevel": MessageLookupByLibrary.simpleMessage("时间到,切换新的关卡"),
    "timeUp": MessageLookupByLibrary.simpleMessage("时间到"),
    "titleGuessIs": MessageLookupByLibrary.simpleMessage("答错了,我猜这是"),
    "toBeContinued": MessageLookupByLibrary.simpleMessage("待续..."),
    "to_unlock": MessageLookupByLibrary.simpleMessage("解锁"),
    "try_again": MessageLookupByLibrary.simpleMessage("再试一次"),
    "twitter": MessageLookupByLibrary.simpleMessage("Twitter"),
    "underDevelopment": MessageLookupByLibrary.simpleMessage("正在开发中…"),
    "unlock": MessageLookupByLibrary.simpleMessage("解锁"),
    "upgrade": MessageLookupByLibrary.simpleMessage("升级"),
    "userAnswer": MessageLookupByLibrary.simpleMessage("用户答案"),
    "veryNecessary": MessageLookupByLibrary.simpleMessage("非常需要"),
    "vip": MessageLookupByLibrary.simpleMessage("VIP"),
    "vip_features": MessageLookupByLibrary.simpleMessage("访问所有功能\n移除所有广告"),
    "vip_month": m18,
    "vip_month_desc": m19,
    "vip_remove_ad": m20,
    "vip_user_tip": MessageLookupByLibrary.simpleMessage("您已成为VIP用户."),
    "vip_week": m21,
    "vip_week_desc": m22,
    "vip_year": m23,
    "vip_year_desc": m24,
    "washTheToilet": MessageLookupByLibrary.simpleMessage("洗马桶"),
    "welcome_back": MessageLookupByLibrary.simpleMessage("欢迎回来"),
    "whetherToOpenTheStoryMode": MessageLookupByLibrary.simpleMessage(
      "是否打开故事模式？",
    ),
    "whichImageDoYouLikeBetter": MessageLookupByLibrary.simpleMessage(
      "您更喜欢哪个图像?",
    ),
    "whichOfTheFollowingFunctionsDoYouWant":
        MessageLookupByLibrary.simpleMessage("您需要以下哪些功能？"),
    "who_did_it": MessageLookupByLibrary.simpleMessage("是谁干的？"),
    "wouldYouLikeToHelpDuck": MessageLookupByLibrary.simpleMessage("您愿意帮助鸭子吗？"),
    "wrongAnswer": MessageLookupByLibrary.simpleMessage("错误的答案!"),
    "yes": MessageLookupByLibrary.simpleMessage("是"),
    "youBeatLabelOfPeople": m25,
    "yourPetDuckIsBornGoAndSee": MessageLookupByLibrary.simpleMessage(
      "您的宠物鸭出生了",
    ),
    "youth": MessageLookupByLibrary.simpleMessage("青年"),
  };
}
