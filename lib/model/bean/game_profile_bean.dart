import 'dart:collection';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class BaseGameBean {
  final String umentTag;

  const BaseGameBean(this.umentTag);
}

enum EraseType {
  Unrelated, // 无关的
  Correct,
  Error,
}

class EraseItem {
  /// 图片 或 flr
  final String animationEffect;

  /// 能擦的时候 是正确还是错误还是无关的
  final EraseType eraseType;

  /// 需要用代码做动效的时候，通过id去区分使用不同的代码
  final String animId;

  /// 是否能擦
  final bool isErase;

  EraseItem._({this.animationEffect, this.eraseType, this.animId, this.isErase});

  ///  apple_mask_correct.png
  ///  apple_mask_error.png
  ///  apple_mask_unrelated.png
  ///  apple_mask_correct_1.png
  ///  apple_mask_error_1.png
  ///  apple_mask_unrelated_1.png
  ///
  /// 可擦的图片   正确/错误
  factory EraseItem.eraseMaskImage(String levelName, EraseType eraseType, {String nameSuffix}) {
    String typeName = '';
    switch (eraseType) {
      case EraseType.Unrelated:
        typeName = 'unrelated';
        break;
      case EraseType.Correct:
        typeName = 'correct';
        break;
      case EraseType.Error:
        typeName = 'error';
        break;
    }

    var path = 'assets/erase/$levelName\_mask_$typeName${nameSuffix == null ? '' : '_$nameSuffix'}.png';
    return EraseItem._(animationEffect: path, eraseType: eraseType, isErase: true);
  }

  ///  apple_mask_correct.png
  ///  apple_mask_error.png
  ///  apple_mask_unrelated.png
  ///  apple_mask_correct_1.png
  ///  apple_mask_error_1.png
  ///  apple_mask_unrelated_1.png
  ///
  /// 可擦的动效图片
  factory EraseItem.eraseMaskImageAnim(String levelName, EraseType eraseType, String animId, {String nameSuffix}) {
    String typeName = '';
    switch (eraseType) {
      case EraseType.Unrelated:
        typeName = 'unrelated';
        break;
      case EraseType.Correct:
        typeName = 'correct';
        break;
      case EraseType.Error:
        typeName = 'error';
        break;
    }

    var path = 'assets/erase/$levelName\_mask_$typeName${nameSuffix == null ? '' : '_$nameSuffix'}.png';
    return EraseItem._(animationEffect: path, eraseType: eraseType, animId: animId, isErase: true);
  }

  ///  apple_mask.png
  ///  apple_mask_1.png
  ///
  /// 不可擦的图片
  factory EraseItem.maskImage(String levelName, {String nameSuffix}) {
    var path = 'assets/erase/$levelName\_mask${nameSuffix == null ? '' : '_$nameSuffix'}.png';
    return EraseItem._(animationEffect: path, isErase: false);
  }

  ///  apple_mask.flr
  ///  apple_mask_1.flr
  ///
  /// 不可擦的动效
  factory EraseItem.maskFlr(String levelName, {String nameSuffix}) {
    var path = 'assets/erase/$levelName\_mask${nameSuffix == null ? '' : '_$nameSuffix'}.flr';
    return EraseItem._(animationEffect: path, isErase: false);
  }
}

class EraseBean extends BaseGameBean {
  final String umentTag;

  /// 背景层  图片或动效文件  不能擦
  ///
  /// 图片  设置normal   正确后通过replace替换名字
  ///   过关前：xxx_normal.png
  ///   过关后：xxx_correct.png
  ///
  /// 动效文件  同一个动效文件 不同的动画名
  ///   过关前： animation: 1
  ///   过关后： animation: 2
  final String animationEffect;

  /// 可以擦的内容   list层级顺序由低到高   最后的显示在最上面
  final List<EraseItem> eraseItemList;

  /// 组合提示的时候，答对后显示勾的位置
  RectScope hookScope;

  /// 错误擦的阈值  必须小于
  final double errorThreshold;

  /// 正确擦的阈值  必须大于 并且 错误小于
  final double correctThreshold;

  EraseBean(this.umentTag, this.animationEffect, this.eraseItemList, {this.hookScope, this.errorThreshold = 0.2, this.correctThreshold = 0.8}) : super(umentTag);

  /// 背景图片
  factory EraseBean.image(String levelName, List<EraseItem> eraseItemList, {double errorThreshold = 0.2, double correctThreshold = 0.8}) {
    return EraseBean('erase_$levelName', 'assets/erase/$levelName\_normal.png', eraseItemList, errorThreshold: errorThreshold, correctThreshold: correctThreshold);
  }

  /// 背景图片  正确 错误  一样的一个  正确的在上面
  factory EraseBean.imageOneBFT(String levelName, {double errorThreshold = 0.2, double correctThreshold = 0.8}) {
    return EraseBean(
      'erase_$levelName',
      'assets/erase/$levelName\_normal.png',
      [EraseItem.eraseMaskImage(levelName, EraseType.Error), EraseItem.eraseMaskImage(levelName, EraseType.Correct)],
      errorThreshold: errorThreshold,
      correctThreshold: correctThreshold,
    );
  }

  /// 背景图片  正确 错误  一样的一个  错误的在上面
  factory EraseBean.imageOneBTF(String levelName, {double errorThreshold = 0.2, double correctThreshold = 0.8}) {
    return EraseBean(
      'erase_$levelName',
      'assets/erase/$levelName\_normal.png',
      [EraseItem.eraseMaskImage(levelName, EraseType.Correct), EraseItem.eraseMaskImage(levelName, EraseType.Error)],
      errorThreshold: errorThreshold,
      correctThreshold: correctThreshold,
    );
  }

  /// 背景图片  正确 一个
  factory EraseBean.imageOneBT(String levelName, {RectScope hookScope}) {
    return EraseBean('erase_$levelName', 'assets/erase/$levelName\_normal.png', [EraseItem.eraseMaskImage(levelName, EraseType.Correct)], hookScope: hookScope);
  }

  /// 背景动效
  factory EraseBean.flr(String levelName, List<EraseItem> eraseItemList, {double errorThreshold = 0.2, double correctThreshold = 0.8}) {
    return EraseBean('erase_$levelName', 'assets/erase/$levelName.flr', eraseItemList, errorThreshold: errorThreshold, correctThreshold: correctThreshold);
  }

  /// 背景动效  正确 错误  一样的一个  正确的在上面
  factory EraseBean.flrOneBFT(String levelName, {double errorThreshold = 0.2, double correctThreshold = 0.8}) {
    return EraseBean(
      'erase_$levelName',
      'assets/erase/$levelName.flr',
      [EraseItem.eraseMaskImage(levelName, EraseType.Error), EraseItem.eraseMaskImage(levelName, EraseType.Correct)],
      errorThreshold: errorThreshold,
      correctThreshold: correctThreshold,
    );
  }

  /// 背景动效  正确 错误  一样的一个  错误的在上面
  factory EraseBean.flrOneBTF(String levelName, {double errorThreshold = 0.2, double correctThreshold = 0.8}) {
    return EraseBean(
      'erase_$levelName',
      'assets/erase/$levelName.flr',
      [EraseItem.eraseMaskImage(levelName, EraseType.Correct), EraseItem.eraseMaskImage(levelName, EraseType.Error)],
      errorThreshold: errorThreshold,
      correctThreshold: correctThreshold,
    );
  }

  /// 背景动效  正确 一个
  factory EraseBean.flrOneBT(String levelName, {RectScope hookScope}) {
    return EraseBean('erase_$levelName', 'assets/erase/$levelName.flr', [EraseItem.eraseMaskImage(levelName, EraseType.Correct)], hookScope: hookScope);
  }
}

///游戏配置文件
class GameProfileBean extends BaseGameBean {
  ///该题的答案
  final List<String> answer;

  ///正常情况下的动效文件
  final String animationEffect;

  ///当前关卡的画笔颜色
  final Color drawColor;

  ///当前画画的范围。
  final RectScope rectScope;

  ///这一关的提示图片
  final String tipAnswer;

  final Color rangeTextColor;

  ///这一关的友盟标识
  final String umentTag;

  /// 过关页面查看答案 优先用这个参数去找图片 没有就取answer[0]
  final String userAnswer;

  ///设置按下是否画出
  final bool isDrawPointDown;

  ///是否限制范围
  final bool isScopeDetection;

  /// tflite返回值 取前5个
  final int tfResultCount;

  /// tflite返回值 概率必须大于0.01
  final double tfThreshold;

  ///答案的范围
  final RectScope answerRectScope;

  ///多答案的另一种答案   未用到
  final List<MultipleAnswer> multiAnswers;

  GameProfileBean(this.answer, this.umentTag, this.animationEffect, this.rectScope, this.tipAnswer, this.drawColor,
      {this.rangeTextColor = Colors.white,
      this.userAnswer,
      this.isDrawPointDown = true,
      this.isScopeDetection = false,
      this.tfResultCount = 5,
      this.tfThreshold = 0.01,
      this.multiAnswers,
      this.answerRectScope})
      : super(umentTag);

  @override
  String toString() {
    return 'GameProfileBean{answer: $answer, umentTag: $umentTag animationEffect: $animationEffect, drawColor: $drawColor, tipAnswer: $tipAnswer rectScope: $rectScope}';
  }
}

class RectScope {
  const RectScope(this.left, this.top, this.width, this.height);

  final double left;
  final double top;
  final double width;
  final double height;

  static const RectScope zero = RectScope(0, 0, 0, 0);

  static Rect toRect(RectScope scope) {
    return Rect.fromLTWH(scope.left, scope.top, scope.width, scope.height);
  }

  operator *(double ratio) {
    return RectScope(this.left * ratio, this.top * ratio, this.width * ratio, this.height * ratio);
  }

  @override
  String toString() {
    return 'RectScope{left: $left, top: $top, width: $width, height: $height}';
  }
}

class MultipleAnswer {
  ///该题的答案
  final List<String> answer;

  final String correctEffect;

  const MultipleAnswer({this.answer, this.correctEffect});
}

class GameMultiModeBean extends BaseGameBean {
  final List<BaseGameBean> list;

  final String umentTag;

  const GameMultiModeBean(this.umentTag, this.list) : super(umentTag);
}

///故事模式
class GameStoryBean {
  /// 故事模式下的关卡集合
  final List<GameProfileBean> profileList;

  /// 剧情名
  final String title;

  /// 开始剧情的描述文字
  final String startTitle;

  /// 剧情全部完成后的描述文字
  final String endTitle;

  /// 剧情是否完结
  final bool isStoryOver;

  /// 游戏页面 进度条上一个剧情相关的icon
  final String progressImage;

  /// 剧情列表 item右上角的小红点标识 是否显示
  bool showTag = true;

  /// 剧情结局图  支持不配置
  final List<String> endImages;

  GameStoryBean({this.profileList, this.title, this.startTitle, this.endTitle, this.isStoryOver, this.progressImage, this.endImages});
}

const String springName = 'Spring';

final UnmodifiableListView<GameStoryBean> gameStoryList = UnmodifiableListView<GameStoryBean>([
  GameStoryBean(title: 'the_christmas_festival', startTitle: 'christmas_start', endTitle: 'christmas_end', isStoryOver: true, progressImage: 'assets/images/game_top_bar_christmas_progress.png', profileList: [
        GameProfileBean(["hat", 'triangle', 'pear'], "christmas_hat", "assets/story/christmas_hat_normal.png", RectScope(85, 33, 176, 176), "assets/story/christmas_hat.png", Color(0xffE05555), tfResultCount: 8),
        GameProfileBean(["sled", 'mouth', 'seesaw'], "christmas_sled", "assets/story/christmas_sled_normal.png", RectScope(64, 163, 255, 255), "assets/story/christmas_sled.png", Color(0xffC69E84), tfResultCount: 10),
        GameProfileBean(["gift bag", 'potato', 'alarm clock', 'pear'], "christmas_gift_bag", "assets/story/christmas_gift_bag_normal.png", RectScope(53, 100, 255, 255), "assets/story/christmas_gift_bag.png", Color(0xff647F8C)),
        GameProfileBean(["chimney", 'door', 'square'], "christmas_chimney", "assets/story/christmas_chimney_normal.png", RectScope(131, 115, 176, 176), "assets/story/christmas_chimney.png", Color(0xff54637A)),
        GameProfileBean(["sock", "shoe"], "christmas_socks", "assets/story/christmas_socks_normal.png", RectScope(45, 182, 176, 176), "assets/story/christmas_socks.png", Color(0xffDA4342)),
      ]),
  GameStoryBean(title: "rescue_princess", startTitle: "princess_start", endTitle: "princess_end", isStoryOver: true, progressImage: 'assets/images/game_top_bar_princess_progress.png', endImages: ["assets/story/princess_end_1.png", "assets/story/princess_end_2.png", "assets/story/princess_end_3.png"], profileList: [
    GameProfileBean(["sword",], "princess_sword", "assets/story/princess_sword_normal.png", RectScope(0, 132, 254, 254), "assets/story/princess_sword.png", Color(0xffDAF9FF), rangeTextColor: Colors.black),
    GameProfileBean(["bridge",], "princess_bridge", "assets/story/princess_bridge_normal.png", RectScope(104, 115, 254, 254), "assets/story/princess_bridge.png", Color(0xffA17F55)),
    GameProfileBean(["cannon",], "princess_cannon", "assets/story/princess_cannon_normal.png", RectScope(66, 215, 176, 176), "assets/story/princess_cannon.png", Color(0xff4E5061)),
    GameProfileBean(["ladder",], "princess_ladder", "assets/story/princess_ladder_normal.png", RectScope(104, 151, 254, 254), "assets/story/princess_ladder.png", Color(0xffCC9C62)),
    GameProfileBean(["bow", 'harp', 'triangle', "leaf"], "princess_bow", "assets/story/princess_bow_normal.png", RectScope(134, 142, 176, 176), "assets/story/princess_bow.png", Color(0xff976B56), tfResultCount: 15, tfThreshold: 0.001),
    GameProfileBean(["horse",], "princess_horse", "assets/story/princess_horse_normal.png", RectScope(71, 136, 254, 254), "assets/story/princess_horse.png", Color(0xffA1654C)),
    GameProfileBean(["rabbit",], "princess_rabbit", "assets/story/princess_rabbit_normal.png", RectScope(44, 224, 176, 176), "assets/story/princess_rabbit.png", Color(0xffFFFEEC), rangeTextColor: Colors.black),
    GameProfileBean(['campfire', "bonfire"], "princess_bonfire", "assets/story/princess_bonfire_normal.png", RectScope(25, 229, 180, 180), "assets/story/princess_bonfire.png", Color(0xffFF963B)),
    GameProfileBean(['canoe', 'monkey', 'tractor'], "princess_canoe", "assets/story/princess_canoe_normal.png", RectScope(59, 63, 255, 255), "assets/story/princess_canoe.png", Color(0xffBA9577)),
    GameProfileBean(['shark'], "princess_shark", "assets/story/princess_shark_normal.png", RectScope(0, 95, 255, 255), "assets/story/princess_shark.png", Color(0xff4D618A)),
    GameProfileBean(['meat', 'bread', 'potato', 'steak'], "princess_meat", "assets/story/princess_meat_normal.png", RectScope(57, 128, 176, 176), "assets/story/princess_meat.png", Color(0xffE07070)),
    GameProfileBean(['lighthouse'], "princess_lighthouse", "assets/story/princess_lighthouse_normal.png", RectScope(0, 39, 255, 255), "assets/story/princess_lighthouse.png", Color(0xff84A1B5), answerRectScope: RectScope(44, 90, 316, 194)),
    GameProfileBean(["diamond", "apple", "snowman", "triangle"], "princess_diamond", "assets/story/princess_diamond_normal.png", RectScope(5, 133, 176, 176), "assets/story/princess_diamond.png", Color(0xff78D9FF), answerRectScope: RectScope(29, 190, 96, 71)),
    GameProfileBean(['flower'], "princess_flowers", "assets/story/princess_flowers_normal.png", RectScope(92, 99, 176, 176), "assets/story/princess_flowers.png", Color(0xffFC6B6B), answerRectScope: RectScope(183, 188, 30, 36)),
  ]),
  GameStoryBean(title: "help_little_sister", startTitle: "sister_start", endTitle: "sister_end", isStoryOver: false, progressImage: 'assets/images/game_top_bar_sister_progress.png', profileList: [
    GameProfileBean(["scissors"], "sister_scissors", "assets/story/sister_scissors_normal.png", RectScope(68, 203, 180, 180), "assets/story/sister_scissors.png", Color(0xffF0504D)),
    GameProfileBean(["axe"], "sister_axe", "assets/story/sister_axe_normal.png", RectScope(173, 173, 176, 176), "assets/story/sister_axe.png", Color(0xffD6AC82)),
    GameProfileBean(["light bulb"], "sister_light_bulb", "assets/story/sister_light_bulb_normal.png", RectScope(45, 108, 180, 180), "assets/story/sister_light_bulb.png", Color(0xffFFEB00), rangeTextColor: Colors.black, tfResultCount: 10),
    GameProfileBean(["ladder"], "sister_ladder", "assets/story/sister_ladder_normal.png", RectScope(102, 97, 254, 254), "assets/story/sister_ladder.png", Color(0xff946441)),
    GameProfileBean(["wooden stick", "baseball bat", "marker"], "sister_wooden_stick", "assets/story/sister_wooden_stick_normal.png", RectScope(59, 142, 176, 176), "assets/story/sister_wooden_stick.png", Color(0xff916B52)),
    GameProfileBean(["bone", "dumbbell", "pillow", "whale", "crocodile"], "sister_bone", "assets/story/sister_bone_normal.png", RectScope(122, 188, 176, 176), "assets/story/sister_bone.png", Color(0xffFFF395), rangeTextColor: Colors.black),
  ]),
  GameStoryBean(title: 'survival_on_a_Deserted_Island', startTitle: 'island_start', endTitle: 'island_end', isStoryOver: false, progressImage: 'assets/images/game_top_bar_island_progress.png', profileList: [
        GameProfileBean(["shorts"], "island_shorts", "assets/story/island_shorts_normal.png", RectScope(34, 117, 255, 255), "assets/story/island_shorts.png", Color(0xff544932)),
        GameProfileBean(["fishing rod", 'mountain', 'boomerang'], "island_fishing_rod", "assets/story/island_fishing_rod_normal.png", RectScope(70, 103, 255, 255), "assets/story/island_fishing_rod.png", Color(0xffBA9577)),
        GameProfileBean(["campfire"], "island_campfire", "assets/story/island_campfire_normal.png", RectScope(140, 142, 180, 180), "assets/story/island_campfire.png", Color(0xffFF8000)),
        GameProfileBean(["canoe"], "island_canoe", "assets/story/island_canoe_normal.png", RectScope(74, 142, 255, 255), "assets/story/island_canoe.png", Color(0xffBA9577)),
      ]),
  GameStoryBean(title: "person_life", startTitle: "life_start", endTitle: "life_end", isStoryOver: true, progressImage: 'assets/images/game_top_bar_life_progress.png', profileList: [
    GameProfileBean(["bottle", 'candle', 'marker', "birthday cake", "cake"], "life_bottle", "assets/story/life_bottle_normal.png", RectScope(53, 78, 254, 254), "assets/story/life_bottle.png", Color(0xffF8EDD9), rangeTextColor: Colors.black, tfResultCount: 10, tfThreshold: 0.001),
    GameProfileBean(["circle",], "life_circle", "assets/story/life_circle_normal.png", RectScope(136, 200, 176, 176), "assets/story/life_circle.png", Color(0xffF0504D)),
    GameProfileBean(["book",], "life_book", "assets/story/life_book_normal.png", RectScope(180, 137, 176, 176), "assets/story/life_book.png", Color(0xffE0EFFF), rangeTextColor: Colors.black),
    GameProfileBean(["eyeglasses",], "life_eyeglasses", "assets/story/life_eyeglasses_normal.png", RectScope(185, 28, 176, 176), "assets/story/life_eyeglasses.png", Color(0xffFFEB00), rangeTextColor: Colors.black),
    GameProfileBean(["pants",], "life_pants", "assets/story/life_pants_normal.png", RectScope(185, 193, 176, 176), "assets/story/life_pants.png", Color(0xff826844)),
    GameProfileBean(["diamond", "apple", "snowman"], "life_ring", "assets/story/life_ring_normal.png", RectScope(93, 128, 176, 176), "assets/story/life_ring.png", Color(0xffBFEFFF), rangeTextColor: Colors.black, tfResultCount: 10),
    GameProfileBean(["hair", "grass", "helmet"], "life_hair", "assets/story/life_hair_normal.png", RectScope(100, 53, 176, 176), "assets/story/life_hair.png", Color(0xff615439)),
    GameProfileBean(["family", "yoga"], "life_family", "assets/story/life_family_normal.png", RectScope(53, 114, 255, 255), "assets/story/life_family.png", Color(0xffFFE4E0), rangeTextColor: Colors.black, tfResultCount: 10),
    GameProfileBean(["wheelchair", "tractor", "toilet"], "life_wheelchair", "assets/story/life_wheelchair_normal.png", RectScope(145, 210, 176, 176), "assets/story/life_wheelchair.png", Color(0xffCCE4EC), rangeTextColor: Colors.black),
    GameProfileBean(["alarm clock"], "life_alarm_clock", "assets/story/life_alarm_clock_normal.png", RectScope(173, 96, 176, 176), "assets/story/life_alarm_clock.png", Color(0xffF0504D)),
  ]),
  GameStoryBean(title: "escape_from_the_castle", startTitle: "castle_start", endTitle: "castle_end", isStoryOver: true, progressImage: 'assets/images/game_top_bar_castle_progress.png', profileList: [
    GameProfileBean(["axe"], "castle_axe", "assets/story/castle_axe_normal.png", RectScope(92, 168, 176, 176), "assets/story/castle_axe.png", Color(0xffB8D3EC), rangeTextColor: Colors.black),
    GameProfileBean(["head", "face", "smiley face"], "castle_head", "assets/story/castle_head_normal.png", RectScope(11, 77, 176, 176), "assets/story/castle_head.png", Color(0xffFFDFDF), rangeTextColor: Colors.black),
    GameProfileBean(["cross", "church", "nail"], "castle_cross", "assets/story/castle_cross_normal.png", RectScope(86, 147, 176, 176), "assets/story/castle_cross.png", Color(0xff4F5169)),
    GameProfileBean(["remote control"], "castle_remote_control", "assets/story/castle_remote_control_normal.png", RectScope(30, 114, 246, 246), "assets/story/castle_remote_control.png", Color(0xff404977)),
    GameProfileBean(["dog"], "castle_dog", "assets/story/castle_dog_normal.png", RectScope(46, 129, 246, 246), "assets/story/castle_dog.png", Color(0xffFFA347), tfResultCount: 10),
    GameProfileBean(["mirror", "door", "skyscraper"], "castle_mirror", "assets/story/castle_mirror_normal.png", RectScope(115, 125, 246, 246), "assets/story/castle_mirror.png", Color(0xff8AC4EB)),
    GameProfileBean(["coffin", "door", "skyscraper"], "castle_coffin", "assets/story/castle_coffin_normal.png", RectScope(105, 107, 255, 255), "assets/story/castle_coffin.png", Color(0xffF7C265)),
    GameProfileBean(["cloud", "pond"], "castle_cloud", "assets/story/castle_cloud_normal.png", RectScope(185, 68, 176, 176), "assets/story/castle_cloud.png", Color(0xff6779A3)),
    GameProfileBean(["alarm clock"], "castle_alarm_clock", "assets/story/castle_alarm_clock_normal.png", RectScope(178, 171, 180, 180), "assets/story/castle_alarm_clock.png", Color(0xffE0544F)),
  ]),
  GameStoryBean(title: springName, startTitle: 'spring_start', endTitle: 'spring_end', isStoryOver: true, progressImage: 'assets/images/game_top_bar_spring_progress.png', profileList: [
    GameProfileBean(["matches", "popsicle", "lollipop", 'candle'], "spring_matches", "assets/story/spring_matches_normal.png", RectScope(116, 215, 176, 176), "assets/story/spring_matches.png", Color(0xffFC7373), answerRectScope: RectScope(190, 325, 28, 18)),
    GameProfileBean(["brush", 'paintbrush', 'pencil', 'golf club'], "spring_brush", "assets/story/spring_brush_normal.png", RectScope(7, 164, 176, 176), "assets/story/spring_brush.png", Color(0xffC28D5B), answerRectScope: RectScope(81, 206, 14, 62), userAnswer: 'paintbrush'),
    GameProfileBean(["ladder"], "spring_ladder", "assets/story/spring_ladder_normal.png", RectScope(53, 99, 255, 255), "assets/story/spring_ladder.png", Color(0xffA17147), answerRectScope: RectScope(139, 107, 83, 227)),
    GameProfileBean(["red envelope", 'paint can', 'cup'], "spring_red_envelope", "assets/story/spring_red_envelope_normal.png", RectScope(107, 162, 176, 176), "assets/story/spring_red_envelope.png", Color(0xffFC5E4F), answerRectScope: RectScope(184, 227, 22, 26), userAnswer: 'cup'),
    GameProfileBean(["power outlet"], "spring_power_outlet", "assets/story/spring_power_outlet_normal.png", RectScope(56, 80, 176, 176), "assets/story/spring_power_outlet.png", Color(0xffE5F1FF), rangeTextColor: Colors.black, answerRectScope: RectScope(119, 152, 50, 34)),
  ])
]);

final UnmodifiableListView<BaseGameBean> gameNormalList = UnmodifiableListView<BaseGameBean>([
  // 1.擦如花的胡子  帮我剃胡子！
  EraseBean.flrOneBFT('ruhua_beard'),
  // 2.擦警示牌 好想上厕所！
  EraseBean.flr('warning_sign', [
    EraseItem.eraseMaskImage('warning_sign', EraseType.Error),
    EraseItem.eraseMaskImage('warning_sign', EraseType.Correct),
    EraseItem.maskFlr('warning_sign'),
  ]),
  // 3.擦蛀虫  让河马不伤心！
  EraseBean.flrOneBFT('moth'),
  // 4.擦限速牌  如何让他开得更快
  EraseBean.flrOneBFT('speed_limit'),
  // 5.擦井盖  解救这个盲人！
  EraseBean.flrOneBFT('manhole_cover'),
  // 6.擦老鼠  让女孩不再害怕！
  EraseBean.flrOneBFT('mouse'),
  // 7.擦妈妈  妈妈隐藏了什么
  EraseBean.flrOneBT('mom'),
  // 8.擦腿毛  该刮腿毛了！
  EraseBean.flrOneBFT('leg_hair'),
  // 9.擦电视屏幕  妈妈回来了！
  EraseBean.flrOneBFT('tv_screen'),
  // 10.擦蜜蜂  我快憋不住了
  EraseBean.flrOneBFT('bee'),

  // 11.擦被子  男孩藏了什么？
  EraseBean.flrOneBFT('quilt'),
  // 12.擦x一半  帮帮他！
  EraseBean.flrOneBFT('cross', errorThreshold: 0.05),
  // 13.擦插座  让女孩变得热辣
  EraseBean.flrOneBFT('socket'),
  // 14.擦电线  天黑别出来了...
  EraseBean.flrOneBFT('wire'),
  // 15.擦浴帘  猫咪在哪里?
  EraseBean.flr('shower_curtain', [
    EraseItem.eraseMaskImage('shower_curtain', EraseType.Unrelated),
    EraseItem.eraseMaskImage('shower_curtain', EraseType.Correct),
  ]),
  // 16.擦烟、火  救救她
  EraseBean.flrOneBT('smoke_fire'),
  // 17.擦锁  救救它们
  EraseBean.flr('lock', [
    EraseItem.eraseMaskImage('lock', EraseType.Error),
    EraseItem.eraseMaskImageAnim('lock', EraseType.Error, 'anim_lock', nameSuffix: '2'),
    EraseItem.eraseMaskImage('lock', EraseType.Correct),
  ],errorThreshold: 0.01, correctThreshold: 0.7),
  // 18.擦裤子鞋子  这个男的隐瞒了什么
  EraseBean.flrOneBFT('pants_shoes'),
  // 19.擦笑着的男生的头发  怎么让他不被嘲笑
  EraseBean.flrOneBFT('smiling_boy_hair'),
  // 20.擦女孩的长发  帮她剪齐耳短发
  EraseBean.flrOneBFT('girl_long_hair'),

  // 21.擦404  解决社畜的烦恼！
  EraseBean.flrOneBTF('404', errorThreshold: 0.01),
  // 22.擦衣柜  意想不到的第三者！
  // EraseBean.flrOneBFT('wardrobe'),
  EraseBean.imageOneBFT('wardrobe'),
  // 23.擦问号  怎么让警察发现小偷？
  EraseBean.flr('question_mark', [
    EraseItem.eraseMaskImage('question_mark', EraseType.Correct),
    EraseItem.eraseMaskImage('question_mark', EraseType.Error),
    EraseItem.maskFlr('question_mark'),
  ], correctThreshold: 0.7),
  // 24.擦猫  打破僵局
  EraseBean.flrOneBFT('cat', errorThreshold: 0.05),
  // 25.擦窗帘  对面在做什么？
  EraseBean.flrOneBFT('curtain', correctThreshold: 0.5),
  // 26.擦模糊的部分  让画面变得清晰
  EraseBean.flrOneBT('blur_area'),
  // 27.擦鲜花  阿嚏！怎、怎么停止打喷嚏？
  EraseBean.flr('fresh_flowers', [
    EraseItem.eraseMaskImage('fresh_flowers', EraseType.Error),
    EraseItem.eraseMaskImageAnim('fresh_flowers', EraseType.Correct, 'anim_fresh_flowers'),
  ]),
  // 28.擦左半边的纸  想办法打开密码箱
  EraseBean.flr('left_half_paper', [
    EraseItem.eraseMaskImage('left_half_paper', EraseType.Unrelated),
    EraseItem.eraseMaskImage('left_half_paper', EraseType.Error),
    EraseItem.eraseMaskImage('left_half_paper', EraseType.Correct),
  ], errorThreshold: 0.01, correctThreshold: 0.65),
  // 29.擦太阳  怎么让裙子变得更漂亮？
  EraseBean.flrOneBFT('sun'),
  // 30.擦学生的气泡  怎么让老师不生气
  EraseBean.flr('student_bubble', [
    EraseItem.eraseMaskImage('student_bubble', EraseType.Error),
    EraseItem.eraseMaskImageAnim('student_bubble', EraseType.Correct, 'anim_student_bubble'),
  ]),
  /// 30

  // 31.擦行李箱拉链  阻止她离开！
  EraseBean.flr('suitcase_zipper', [
    EraseItem.eraseMaskImage('suitcase_zipper', EraseType.Error),
    EraseItem.eraseMaskImageAnim('suitcase_zipper', EraseType.Error, 'anim_suitcase_zipper', nameSuffix: '2'),
    EraseItem.eraseMaskImage('suitcase_zipper', EraseType.Correct),
  ]),
  // 32.擦窗户玻璃和被子  快让她起床
  EraseBean.flrOneBFT('window_glass_quilt', correctThreshold: 0.9, errorThreshold: 0.05),
  // 33.割掉绳子  帮助女孩下来
  EraseBean.flr('cut_rope', [
    EraseItem.eraseMaskImage('cut_rope', EraseType.Error),
    EraseItem.maskFlr('cut_rope'),
    EraseItem.eraseMaskImage('cut_rope', EraseType.Correct),
  ], errorThreshold: 0.05),
  // 34.擦掉'3'  让第二辆车通行！
  EraseBean.flrOneBFT('3', errorThreshold: 0.01),
  // 35.擦掉美人鱼的尾巴  让他们在一起
  EraseBean.flrOneBFT('mermaid_tail', errorThreshold: 0.04),
  // 36.擦掉口红痕和头发  清理出轨证据
  EraseBean.flrOneBT('lipstick_marks_hair'),
  // 37.擦掉肌肉修理工的衣服  修理工喜欢什么？
  EraseBean.flrOneBT('repairman_clothes'),
  // 39.擦掉外套口袋  离开陷阱！
  EraseBean.flr('coat_pocket', [
    EraseItem.eraseMaskImage('coat_pocket', EraseType.Error),
    EraseItem.eraseMaskImage('coat_pocket', EraseType.Correct),
    EraseItem.maskFlr('coat_pocket'),
  ]),
  // 40.擦掉音量条  让他静音
  EraseBean.flrOneBFT('volume_bar'),
  // 41.擦掉绳子  不要让他被追上！
  EraseBean.flrOneBFT('rope', errorThreshold: 0.05),
  /// 40

  // 42.擦掉死结  我没有办法上厕所！
  EraseBean.imageOneBFT('dead_knot'),
  // 48.擦掉桌腿  找出透明人
  EraseBean.imageOneBFT('table_legs'),
  // 57.擦掉灯  找到房间的门
  EraseBean.imageOneBFT('light'),
  // 58.擦掉眼镜上的眼睛  谁没认真上课？
  EraseBean.imageOneBFT('eye_on_glasses'),
  // 60.擦掉楼层号I和钉子  让房号对上！
  EraseBean.image('floor_number_and_nails', [
    EraseItem.eraseMaskImage('floor_number_and_nails', EraseType.Error),
    EraseItem.eraseMaskImage('floor_number_and_nails', EraseType.Correct),
    EraseItem.maskImage('floor_number_and_nails'),
  ]),
  /// 45





  GameProfileBean(["apple"], "apple", "assets/animations/apple.flr", RectScope(133, 32, 200, 200), "assets/answers/apple.png", Color(0xffFF0000),isScopeDetection: true),
  GameProfileBean(["rope","line"],"line_swing","assets/animations/line_swing_normal.png",RectScope(87, 68, 255, 255),"assets/answers/line_swing.png",Color(0xffFFC35A),tfResultCount: 1,tfThreshold: 0.15, isDrawPointDown: false,isScopeDetection: true, answerRectScope: RectScope(239, 77, 8, 165), userAnswer: 'line'),
  GameProfileBean(["leaf",],"leaf","assets/animations/leaf.flr",RectScope(92, 196, 176, 176),"assets/answers/leaf.png",Color(0xff72BF71),isScopeDetection: true),
  GameProfileBean(["mouth", "banana", "necklace", "canoe", "circle", 'watermelon'], "mouth", "assets/animations/mouth_normal.png", RectScope(92, 127, 176, 176), "assets/answers/mouth.png", Color(0xffF2413E),isScopeDetection: true, answerRectScope: RectScope(151, 243, 53, 29)),
  GameProfileBean(["ladder"], "ladder", "assets/animations/ladder_normal.png", RectScope(105, 126, 255, 255), "assets/answers/ladder.png", Color(0xffcc9c62),isScopeDetection: true, answerRectScope: RectScope(163, 112, 130, 283)),
  GameProfileBean(["balance beam","line"],"balance_beam","assets/animations/balance_beam_normal.png",RectScope(58, 96, 246, 246),"assets/answers/balance_beam.png",Color(0xffBA4545),isDrawPointDown: false,tfThreshold: 0.15, answerRectScope: RectScope(58, 170, 243, 49), userAnswer: 'line'),
  GameProfileBean(["cage","jail"], "jail", "assets/animations/jail_normal.png", RectScope(91, 61, 255, 255), "assets/answers/jail.png", Color(0xFFFFB208), rangeTextColor: Colors.black,isScopeDetection: true, answerRectScope: RectScope(152, 83, 162, 168), userAnswer: 'jail'),
  EraseBean.imageOneBT("stone"),
  EraseBean.imageOneBT("bucket"),
  GameProfileBean(["traffic light", "circle"], "traffic_light", "assets/animations/traffic_light_normal.png", RectScope(84, 120, 176, 176), "assets/answers/traffic_light.png", Color(0xff00D595),isScopeDetection: true, answerRectScope: RectScope(148, 177, 52, 52), userAnswer: 'circle'),

  GameProfileBean(["soccer ball", 'wheel',"circle"], "soccer_ball", "assets/animations/soccer_ball_normal.png", RectScope(125, 246, 176, 176), "assets/answers/soccer_ball.png", Color(0xff7B8890),isScopeDetection: true, answerRectScope: RectScope(181, 301, 72, 73)),
  GameProfileBean(["pillow", "square", "circle"], "pillow", "assets/animations/pillow.flr", RectScope(105, 130, 255, 255), "assets/answers/pillow.png", Color(0xffFFB208),isScopeDetection: true),
  GameProfileBean(["tooth", "square"], "tooth", "assets/animations/tooth.flr", RectScope(75, 137, 176, 176), "assets/answers/tooth.png", Color(0xffFFB100), tfResultCount: 10,isScopeDetection: true),
  GameProfileBean(["wheel", "soccer ball", 'donut', 'circle'], "wheel", "assets/animations/wheel.flr", RectScope(22, 215, 176, 176), "assets/answers/wheel.png", Color(0xff908485),isScopeDetection: true, userAnswer: 'circle'),
  GameProfileBean(["television", "square"], "television", "assets/animations/television_normal.png", RectScope(53, 28, 255, 255), "assets/answers/television.png", Color(0xff5373AD),isScopeDetection: true, answerRectScope: RectScope(95, 15, 181, 115)),
  GameProfileBean(["shower curtain","square","jail"],"shower_curtain","assets/animations/shower_curtain_normal.png",RectScope(38, 65, 255, 255),"assets/answers/shower_curtain.png",Color(0xffD98755),isScopeDetection: true, answerRectScope: RectScope(26, 67, 278, 323), userAnswer: 'square'),
  GameProfileBean(["rain"], "rain", "assets/animations/rain.flr", RectScope(53, 30, 255, 255), "assets/answers/rain.png", Color(0xff0089FF),isDrawPointDown: false),
  EraseBean.imageOneBT("num_4"),
  EraseBean.imageOneBT("glass"),
  GameProfileBean(["sock", "shoe"], "sock", "assets/animations/sock_normal.png", RectScope(47, 88, 255, 255), "assets/answers/sock.png", Color(0xffF2413E), tfResultCount: 15, tfThreshold: 0.001,isScopeDetection: true, answerRectScope: RectScope(68, 131, 205, 195)),
  //20
  GameProfileBean(["nail", "matches"], "nail", "assets/animations/nail_normal.png", RectScope(120, 110, 176, 176), "assets/answers/nail.png", Color(0xff87a09e),isDrawPointDown:false,isScopeDetection: true, answerRectScope: RectScope(208, 170, 17, 18)),
  GameProfileBean(["parking line","line"],"line_parking","assets/animations/line_parking.flr",RectScope(180, 228, 176, 176),"assets/answers/line_parking.png",Color(0xffFF0000),tfResultCount: 1,tfThreshold:0.15,isDrawPointDown: false,isScopeDetection: true, userAnswer: 'line'),
  GameProfileBean(["circle",],"circle_archery","assets/animations/circle_archery.flr",RectScope(185, 67, 176, 176),"assets/answers/circle_archery.png",Color(0xffEB6854)),
  GameProfileBean(["sun", 'lion', 'circle'], "sun", "assets/animations/sun.flr", RectScope(105, 30, 255, 255), "assets/answers/sun.png", Color(0xffFF7F00),isScopeDetection: true),
  GameProfileBean(["banana"], "banana", "assets/animations/banana_normal.png", RectScope(96, 134, 255, 255), "assets/answers/banana.png", Color(0xffFFB208), answerRectScope: RectScope(86.5, 248.5, 47, 91.5)),
  GameProfileBean(["safety helmet","hat","helmet"],"safety_helmet","assets/animations/safety_helmet_normal.png",RectScope(119, 93, 176, 176),"assets/answers/safety_helmet.png",Color(0xffFFE26E),rangeTextColor: Colors.black, userAnswer: 'helmet'),
  GameProfileBean(["nose"], "nose", "assets/animations/nose_normal.png", RectScope(92, 127, 176, 176), "assets/answers/nose.png", Color(0xffFFB616),isScopeDetection: true, answerRectScope: RectScope(158, 189, 38, 36)),
  EraseBean.imageOneBT("leaves"),
  EraseBean.imageOneBT("water"),
  GameProfileBean(["basketball","circle"], "basketball", "assets/animations/basketball.flr", RectScope(53, 78, 255, 255), "assets/answers/basketball.png", Color(0xffD90000),isScopeDetection: true),

  GameProfileBean(["spider"], "spider", "assets/animations/spider_normal.png", RectScope(51, 146, 176, 176), "assets/answers/spider.png", Color(0xff6f3636)),
  GameProfileBean(["belt", 'bandage',"bench","keyboard"], "belt", "assets/animations/belt_normal.png", RectScope(104, 163, 176, 176), "assets/answers/belt.png", Color(0xffA55600), answerRectScope: RectScope(120, 265, 88, 25)),
  GameProfileBean(["lightning"], "lightning", "assets/animations/lightning.flr", RectScope(53, 32, 255, 255), "assets/answers/lightning.png", Color(0xffFFB100)),
  GameProfileBean(["scissors",],"scissors_nose_hair","assets/animations/scissors_nose_hair_normal.png",RectScope(92, 104, 176, 176),"assets/answers/scissors_nose_hair.png",Color(0xff00BAFF), answerRectScope: RectScope(39, 346, 112, 60)),
  GameProfileBean(["matches", "popsicle", "lollipop", 'candle'], "matches", "assets/animations/matches.flr", RectScope(116, 107, 176, 176), "assets/answers/matches.png", Color(0xffFFB208),isScopeDetection: true),
  GameProfileBean(["stethoscope"], "stethoscope", "assets/animations/stethoscope_normal.png", RectScope(105, 32, 255, 255), "assets/answers/stethoscope.png", Color(0xff9b9b9b),isScopeDetection: true),
  GameProfileBean(["coffee cup", "mug"], "coffee_cup", "assets/animations/coffee_cup_normal.png", RectScope(114, 92, 176, 176), "assets/answers/coffee_cup.png", Color(0xffdbe6e5), rangeTextColor: Colors.black, answerRectScope: RectScope(184, 190, 46, 35)),
  GameProfileBean(["alarm clock"], "alarm_clock", "assets/animations/alarm_clock_normal.png", RectScope(185, 145, 176, 176), "assets/answers/alarm_clock.png", Color(0xffFF0000)),
  GameProfileBean(["balloon","lollipop"],"balloon","assets/animations/balloon.flr",RectScope(6, 30, 255, 255),"assets/answers/balloon.png",Color(0xffEC6E6E), userAnswer: 'lollipop'),
  GameMultiModeBean('erase_peeping', [
    EraseBean.flrOneBT("frame", hookScope: RectScope(36, 160, 57, 57)),
    GameProfileBean(["cell phone"], "erase_cell_phone", "assets/erase/frame.flr", RectScope(56, 127, 255, 255), "assets/answers/erase_cell_phone.png", Color(0xffD4EDFF), rangeTextColor: Colors.black),
  ]),
  //40
  GameProfileBean(["skull"], "skull", "assets/animations/skull_normal.png", RectScope(185, 27, 176, 176), "assets/answers/skull.png", Color(0xffFFB208),isScopeDetection: true, answerRectScope: RectScope(254, 100, 63, 61)),
  GameProfileBean(["birthday cake"], "birthday_cake", "assets/animations/birthday_cake.flr", RectScope(53, 127, 255, 255), "assets/answers/birthday_cake.png", Color(0xff925717),isScopeDetection: true),
  GameProfileBean(["wristwatch"], "wristwatch", "assets/animations/wristwatch.flr", RectScope(105, 41, 255, 255), "assets/answers/wristwatch.png", Color(0xffFFD800)),
  GameProfileBean(["shovel"], "shovel", "assets/animations/shovel_normal.png", RectScope(82, 88, 255, 255), "assets/answers/shovel.png", Color(0xffffb208)),
  GameProfileBean(["vase","wine bottle","wine glass"], "vase", "assets/animations/vase_normal.png", RectScope(53, 79, 255, 255), "assets/answers/vase.png", Color(0xfff8ff99), rangeTextColor: Colors.black),
  GameProfileBean(["scissors"], "scissors", "assets/animations/scissors_normal.png", RectScope(27, 36, 176, 176), "assets/answers/scissors.png", Color(0xffFF0000)),
  GameProfileBean(["suitcase"], "suitcase", "assets/animations/suitcase_normal.png", RectScope(53, 175, 255, 255), "assets/answers/suitcase.png", Color(0xffff0000)),
  GameProfileBean(["megaphone"], "megaphone", "assets/animations/megaphone_normal.png", RectScope(46, 74, 176, 176), "assets/answers/megaphone.png", Color(0xffff0000),isScopeDetection: true),
  GameProfileBean(["tornado"], "tornado", "assets/animations/tornado_normal.png", RectScope(105, 37, 255, 255), "assets/answers/tornado.png", Color(0xffffb208)),
  GameMultiModeBean('erase_thief', [
    EraseBean.flrOneBT("ladder", hookScope: RectScope(84, 105, 57, 57)),
    GameProfileBean(["ambulance"], "ambulance", "assets/erase/ladder.flr", RectScope(47, 102, 255, 255), "assets/answers/balloon.png", Color(0xffD4EDFF), rangeTextColor: Colors.black),
  ]),

  GameProfileBean(["washing machine", 'paint can', 'barn', 'passport'], "washing_machine", "assets/animations/washing_machine_normal.png", RectScope(18, 76, 255, 255), "assets/answers/washing_machine.png", Color(0xffeaf2e3), rangeTextColor: Colors.black),
  GameProfileBean(["hot air balloon"],"hot_air_balloon","assets/animations/hot_air_balloon_normal.png",RectScope(53, 30, 255, 255),"assets/answers/hot_air_balloon.png",Color(0xffFF8550)),
  GameProfileBean(["toilet plug","shovel","broom"],"toilet_plug","assets/animations/toilet_plug_normal.png",RectScope(10, 32, 255, 255),"assets/answers/toilet_plug.png",Color(0xffDB4730),tfThreshold: 0.1,isScopeDetection: true, userAnswer: 'shovel'),
  GameProfileBean(["bone","dumbbell","pillow","whale","crocodile"],"bone","assets/animations/bone_normal.png",RectScope(75, 178, 176, 176),"assets/answers/bone.png",Color(0xffFFF395),rangeTextColor: Colors.black, userAnswer: 'pillow'),
  GameProfileBean(["razor","mailbox","frying pan","spoon"],"razor","assets/animations/razor_normal.png",RectScope(41, 79, 176, 176),"assets/answers/razor.png",Color(0xffBCD0CE),rangeTextColor: Colors.black,tfThreshold: 0.01, userAnswer: 'mailbox'),
  GameProfileBean(["lid","flying saucer","purse","circle"],"lid","assets/animations/lid_normal.png",RectScope(99, 85, 176, 176),"assets/answers/lid.png",Color(0xffFFEB00),rangeTextColor: Colors.black,isScopeDetection: true, userAnswer: 'circle'),
  GameProfileBean(["sword"], "sword", "assets/animations/sword.flr", RectScope(137, 60, 176, 176), "assets/answers/sword.png", Color(0xffd8f3f3), rangeTextColor: Colors.black,isScopeDetection: true),
  GameProfileBean(["campfire"],"campfire","assets/animations/campfire_normal.png",RectScope(117, 121, 176, 176),"assets/answers/campfire.png",Color(0xffFF963B),isScopeDetection: true),
  GameProfileBean(["eyeglasses",],"eyeglasses","assets/animations/eyeglasses_normal.png",RectScope(185, 30, 176, 176),"assets/answers/eyeglasses.png",Color(0xffFFEB00)),
  GameProfileBean(["play key","harp","triangle","clock"],"play_key","assets/animations/play_key_normal.png",RectScope(82, 82, 176, 176),"assets/answers/play_key.png",Color(0xffFFAC63), userAnswer: 'triangle'),
  ///60
  GameProfileBean(["skirt","tent","triangle"],"skirt","assets/animations/skirt_normal.png",RectScope(0, 30, 176, 176),"assets/answers/skirt.png",Color(0xffE2F6FF),rangeTextColor: Colors.black,isScopeDetection: true, userAnswer: 'triangle'),
  GameProfileBean(["flashlight","sleeping bag"],"flashlight","assets/animations/flashlight_normal.png",RectScope(39, 203, 176, 176),"assets/answers/flashlight.png",Color(0xffFF4D4A)),
  GameProfileBean(["light bulb",],"light_bulb","assets/animations/game_light_bulb.flr",RectScope(90, 50, 180, 180),"assets/answers/light_bulb.png",Color(0xffFFEB00),tfResultCount: 10,rangeTextColor: Colors.black),
  GameProfileBean(["mountain",],"mountain","assets/animations/mountain_normal.png",RectScope(53, 70, 255, 255),"assets/answers/mountain.png",Color(0xffA7D6AA)),
  GameProfileBean(["traffic light",],"traffic_light_old_lady","assets/animations/traffic_light_old_lady_normal.png",RectScope(105, 32, 255, 255),"assets/answers/traffic_light_old_lady.png",Color(0xffFF0000)),
  GameProfileBean(["warning sign","triangle"],"warning_sign","assets/animations/warning_sign_normal.png",RectScope(52, 235, 176, 176),"assets/answers/warning_sign.png",Color(0xffE94A4A),isScopeDetection: true, answerRectScope: RectScope(59, 323, 110, 94), userAnswer: 'triangle'),
  GameProfileBean(["fish",],"fish","assets/animations/fish_normal.png",RectScope(24, 170, 255, 255),"assets/answers/fish.png",Color(0xff92BDE8),isScopeDetection: true),
  GameProfileBean(["ice cream",],"ice_cream","assets/animations/ice_cream_normal.png",RectScope(137, 107, 176, 176),"assets/answers/ice_cream.png",Color(0xffFFEB00),rangeTextColor: Colors.black),
  GameProfileBean(["microphone","lollipop"],"microphone","assets/animations/microphone.flr",RectScope(30, 95, 176, 176),"assets/answers/microphone.png",Color(0xff6991EA),isScopeDetection: true),
  GameProfileBean(["mosquito",],"mosquito","assets/animations/mosquito_normal.png",RectScope(105, 65, 255, 255),"assets/answers/mosquito.png",Color(0xffB4B4B4)),

  GameProfileBean(["spoon", "peanut"], "spoon", "assets/animations/spoon_normal.png", RectScope(59, 143, 176, 176), "assets/answers/spoon.png", Color(0xffffb208)),
  GameProfileBean(["sun", 'circle'],"sun_flower","assets/animations/sun_flower_normal.png",RectScope(105, 30, 255, 255),"assets/answers/sun_flower.png",Color(0xffFFA742),isScopeDetection: true),
  GameProfileBean(["tooth","square"],"tooth_people","assets/animations/tooth_people_normal.png",RectScope(79, 84, 176, 176),"assets/answers/tooth_people.png",Color(0xffFFFCC0),rangeTextColor: Colors.black,tfResultCount: 10),
  GameProfileBean(["pliers",],"pliers","assets/animations/pliers_normal.png",RectScope(32, 71, 255, 255),"assets/answers/pliers.png",Color(0xffBCD0CE),rangeTextColor: Colors.black,isScopeDetection: true),
  GameProfileBean(["cloud","pond"], "cloud", "assets/animations/cloud_normal.png", RectScope(105, 30, 255, 255), "assets/answers/cloud.png", Color(0xffEAEAEA),rangeTextColor: Colors.black,isScopeDetection: true),
  GameProfileBean(["dishwasher","power outlet"],"dishwasher","assets/animations/dishwasher_normal.png",RectScope(22, 150, 255, 255),"assets/answers/dishwasher.png",Color(0xffD0E9F5),rangeTextColor: Colors.black,tfThreshold: 0.1),
  GameProfileBean(["eraser","door"],"eraser","assets/animations/eraser_normal.png",RectScope(48, 30, 176, 176),"assets/answers/eraser.png",Color(0xffF0D6B1),rangeTextColor: Colors.black,tfResultCount: 8),
  GameProfileBean(["lightning",],"lightning_rob","assets/animations/lightning_rob.flr",RectScope(103, 75, 176, 176),"assets/answers/lightning_rob.png",Color(0xffFFE200),rangeTextColor: Colors.black),
  GameProfileBean(["computer mouse","mouse"],"mouse_computer","assets/animations/mouse_computer_normal.png",RectScope(172, 247, 176, 176),"assets/answers/mouse_computer.png",Color(0xffABBEDB),rangeTextColor: Colors.black, userAnswer: 'mouse'),
  GameProfileBean(["rain",],"rain_ball","assets/animations/rain_ball.flr",RectScope(101, 30, 220, 220),"assets/answers/rain_ball.png",Color(0xff8FDAFF),isDrawPointDown: false),
  ///80
  GameProfileBean(["sun", 'circle'],"sun_vampire","assets/animations/sun_vampire.flr",RectScope(109, 30, 176, 176),"assets/answers/sun_vampire.png",Color(0xffFFA742),isScopeDetection: true),
  GameProfileBean(["picture frame",],"picture_frame","assets/animations/picture_frame_normal.png",RectScope(59, 105, 255, 255),"assets/answers/picture_frame.png",Color(0xffF2D694),rangeTextColor: Colors.black,isScopeDetection: true),
  GameProfileBean(["key",],"key","assets/animations/key_normal.png",RectScope(49, 106, 246, 246),"assets/answers/key.png",Color(0xffACC9F2)),
  GameProfileBean(["cat",],"cat","assets/animations/cat_normal.png",RectScope(71, 175, 255, 255),"assets/answers/cat.png",Color(0xffFFAF69)),
  GameProfileBean(["power outlet",],"power_outlet","assets/animations/power_outlet_normal.png",RectScope(152, 33, 176, 176),"assets/answers/power_outlet.png",Color(0xffC2DDED)),
  GameProfileBean(["fire hydrant",],"fire_hydrant","assets/animations/fire_hydrant.flr",RectScope(101, 250, 176, 176),"assets/answers/fire_hydrant.png",Color(0xffDE5B47)),
  GameProfileBean(["carrot", "string bean"], "carrot", "assets/animations/carrot_normal.png", RectScope(26, 174, 176, 176), "assets/answers/carrot.png", Color(0xfff88359),tfResultCount: 15, answerRectScope: RectScope(71, 245, 45, 48)),
  GameProfileBean(["eye",],"eye","assets/animations/eye.flr",RectScope(100, 56, 176, 176),"assets/answers/eye.png",Color(0xff5F5F5F),tfResultCount: 3),
  GameProfileBean(["saxophone",],"saxophone","assets/animations/saxophone_normal.png",RectScope(86, 120, 245, 245),"assets/answers/saxophone.png",Color(0xffDBA65C),tfResultCount: 3,tfThreshold: 0.1,isScopeDetection: true),
  GameProfileBean(["umbrella",],"umbrella","assets/animations/umbrella_normal.png",RectScope(52, 62, 254, 254),"assets/answers/umbrella.png",Color(0xffFFEF78),rangeTextColor: Colors.black,isScopeDetection: true),

  GameProfileBean(["penguin",],"penguin","assets/animations/penguin_normal.png",RectScope(99, 93, 254, 254),"assets/answers/penguin.png",Color(0xff313131)),
  GameProfileBean(["hammer",],"hammer","assets/animations/hammer_normal.png",RectScope(21, 87, 254, 254),"assets/answers/hammer.png",Color(0xff9FC3E3),rangeTextColor: Colors.black,isScopeDetection: true),
  GameProfileBean(["water","river","ocean"],"water","assets/animations/water_normal.png",RectScope(73, 177, 254, 254),"assets/answers/water.png",Color(0xffD4F6FF),tfResultCount: 2,rangeTextColor: Colors.black,isScopeDetection: true, userAnswer: 'river'),
  GameProfileBean(["lattice","fence","stitches"],"lattice","assets/animations/lattice_normal.png",RectScope(53, 81, 255, 255),"assets/answers/lattice.png",Color(0xffF8EDD9),rangeTextColor: Colors.black,tfResultCount: 2,isScopeDetection: true, userAnswer: 'fence'),
  GameProfileBean(["remote control",],"remote_control","assets/animations/remote_control_normal.png",RectScope(29, 185, 246, 246),"assets/answers/remote_control.png",Color(0xff546161)),
  GameProfileBean(["parachute",],"parachute","assets/animations/parachute_normal.png",RectScope(82, 47, 255, 255),"assets/answers/parachute.png",Color(0xffF26F6F),isScopeDetection: true),
  GameProfileBean(["hot dog","canoe","banana"],"hot_dog","assets/animations/hot_dog_normal.png",RectScope(109, 112, 246, 246),"assets/answers/hot_dog.png",Color(0xffFFB963),isScopeDetection: true, userAnswer: 'banana'),
  GameProfileBean(["barn",],"barn","assets/animations/barn_normal.png",RectScope(92, 162, 246, 246),"assets/answers/barn.png",Color(0xffAD7944),isScopeDetection: true),
  GameProfileBean(["sleeping bag",],"sleeping_bag","assets/animations/sleeping_bag_normal.png",RectScope(41, 110, 255, 255),"assets/answers/sleeping_bag.png",Color(0xff59669C),isScopeDetection: true,tfResultCount: 10),
  GameProfileBean(["lighthouse",],"lighthouse","assets/animations/lighthouse_normal.png",RectScope(105, 30, 255, 255),"assets/answers/lighthouse.png",Color(0xffFFE180),rangeTextColor: Colors.black,isScopeDetection: true),
  ///100
  GameProfileBean(["magnifier","frying pan"],"magnifier","assets/animations/magnifier_normal.png",RectScope(100, 168, 176, 176),"assets/answers/magnifier.png",Color(0xffDE6262), userAnswer: 'frying pan'),
  GameProfileBean(["moon", "circle"], "moon", "assets/animations/moon.flr", RectScope(19, 47, 255, 255), "assets/answers/moon.png", Color(0xffFFD800),isScopeDetection: true),
  GameProfileBean(["snorkel","line"],"snorkel","assets/animations/snorkel_normal.png",RectScope(149, 83, 176, 176),"assets/answers/snorkel.png",Color(0xff9EE5C4),rangeTextColor: Colors.black,isScopeDetection: true, userAnswer: 'line'),
  GameProfileBean(["telescope","circle"],"telescope","assets/animations/telescope_normal.png",RectScope(91, 81, 246, 246),"assets/answers/telescope.png",Color(0xff444D54), userAnswer: 'circle'),
  GameProfileBean(["hook","ear","leg","nose"],"hook","assets/animations/hook_normal.png",RectScope(98, 85, 176, 176),"assets/answers/hook.png",Color(0xff96B6D6),rangeTextColor: Colors.black, userAnswer: 'ear'),
  GameProfileBean(["toothpaste", "marker", "pencil"], "toothpaste", "assets/animations/toothpaste_normal.png", RectScope(107, 46, 255, 255), "assets/answers/toothpaste.png", Color(0xffF2413E),isScopeDetection: true),
  GameProfileBean(["cursor","axe","hammer"],"cursor","assets/animations/cursor_normal.png",RectScope(174, 51, 176, 176),"assets/answers/cursor.png",Color(0xffffffff),rangeTextColor: Colors.black, userAnswer: 'axe'),
  GameProfileBean(["tennis racquet","lollipop"], "tennis_racquet", "assets/animations/tennis_racquet_normal.png", RectScope(102, 28, 255, 255), "assets/answers/tennis_racquet.png", Color(0xff3F8DD6),isScopeDetection: true, answerRectScope: RectScope(213, 74, 104, 180)),
  GameProfileBean(["light bulb",],"light_bulb_edison","assets/animations/light_bulb_edison_normal.png",RectScope(37, 86, 176, 176),"assets/answers/light_bulb_edison.png",Color(0xffFFE999),rangeTextColor: Colors.black),
  GameProfileBean(["banknote","door","square"],"banknote","assets/animations/banknote_normal.png",RectScope(79, 122, 255, 255),"assets/answers/banknote.png",Color(0xff417043), userAnswer: 'square'),

  GameProfileBean(["scissors"],"scissors_parachute","assets/animations/scissors_parachute_normal.png",RectScope(127, 115, 176, 176),"assets/answers/scissors_parachute.png",Color(0xffFF2E2E)),
  GameProfileBean(["snowman"], "snowman", "assets/animations/snowman_normal.png", RectScope(11, 88, 255, 255), "assets/answers/snowman.png", Color(0xffd6f1ff),rangeTextColor: Colors.black),
  GameProfileBean(["hamburger"], "hamburger", "assets/animations/hamburger_normal.png", RectScope(82, 100, 246, 246), "assets/answers/hamburger.png", Color(0xffEDBA6F),rangeTextColor: Colors.black),
  GameProfileBean(["mosquito swatter","tennis racquet","popsicle"], "mosquito_swatter", "assets/animations/mosquito_swatter_normal.png", RectScope(79, 76, 246, 246), "assets/answers/mosquito_swatter.png", Color(0xff99B0F0),rangeTextColor: Colors.black, userAnswer: 'tennis racquet'),
  GameProfileBean(["rollerskates"], "rollerskates", "assets/animations/rollerskates_normal.png", RectScope(86, 197, 176, 176), "assets/answers/rollerskates.png", Color(0xff363C45)),
  GameProfileBean(["syringe"], "syringe", "assets/animations/syringe_normal.png", RectScope(143, 150, 176, 176), "assets/answers/syringe.png", Color(0xff96CCFF),rangeTextColor: Colors.black),
  GameProfileBean(["submarine","pond"], "submarine", "assets/animations/submarine_normal.png", RectScope(65, 121, 255, 255), "assets/answers/submarine.png", Color(0xff364896)),
  GameProfileBean(["keyboard"], "keyboard", "assets/animations/keyboard_normal.png", RectScope(52, 171, 255, 255), "assets/answers/keyboard.png", Color(0xff6E7483)),
  GameProfileBean(["broom"], "broom", "assets/animations/broom_normal.png", RectScope(85, 124, 255, 255), "assets/answers/broom.png", Color(0xffB3864F)),
  GameProfileBean(["flip flops"], "flip_flops", "assets/animations/flip_flops_normal.png", RectScope(98, 171, 255, 255), "assets/answers/flip_flops.png", Color(0xff946E48)),
  ///120
  GameProfileBean(["grass"], "grass", "assets/animations/grass_normal.png", RectScope(92, 163, 176, 176), "assets/answers/grass.png", Color(0xff80C474)),
  GameProfileBean(["axe"], "axe", "assets/animations/axe_normal.png", RectScope(160, 181, 176, 176), "assets/answers/axe.png", Color(0xffACD2E3),rangeTextColor: Colors.black),
  GameProfileBean(["mushroom"], "mushroom", "assets/animations/mushroom_normal.png", RectScope(19, 55, 176, 176), "assets/answers/mushroom.png", Color(0xff6EA2FF)),
  GameProfileBean(["screwdriver"], "screwdriver", "assets/animations/screwdriver_normal.png", RectScope(33, 175, 255, 255), "assets/answers/screwdriver.png", Color(0xff464652)),
  GameProfileBean(["glove","light bulb", "hot air balloon","blueberry"], "glove", "assets/animations/glove_normal.png", RectScope(23, 150, 176, 176), "assets/answers/glove.png", Color(0xffD35757),tfResultCount: 10,tfThreshold: 0.01, userAnswer: 'blueberry'),
  GameProfileBean(["hair dryer","mushroom","mailbox"], "multiple_barbershop", "assets/animations/multiple_barbershop_normal.png", RectScope(25, 78, 176, 176), "assets/answers/multiple_barbershop.png", Color(0xff6EA2FF),tfThreshold: 0.01,tfResultCount: 10, userAnswer: 'mailbox'),
  GameProfileBean(["rain"], "multiple_crow_drinks_water", "assets/animations/multiple_crow_drinks_water_two_normal.png", RectScope(128, 22, 176, 176), "assets/answers/multiple_crow_drinks_water_two.png", Color(0xff80C4FF)),
  GameProfileBean(["hour hand","line"], "hour_hand", "assets/animations/hour_hand_normal.png", RectScope(185, 122, 176, 176), "assets/answers/hour_hand.png", Color(0xffFFDC73),rangeTextColor: Colors.black, userAnswer: 'line'),
  GameProfileBean(["knife"], "knife", "assets/animations/knife_normal.png", RectScope(43, 88, 255, 255), "assets/answers/knife.png", Color(0xffE0F8FF),rangeTextColor: Colors.black),
  GameProfileBean(["rope","circle","pillow"], "rope", "assets/animations/rope_normal.png", RectScope(129, 109, 176, 176), "assets/answers/rope.png", Color(0xff542D15), userAnswer: 'circle'),

  GameProfileBean(["mineral water","wine bottle","vase"], "mineral_water", "assets/animations/mineral_water_normal.png", RectScope(149, 116, 176, 176), "assets/answers/mineral_water.png", Color(0xff6EA2FF), userAnswer: 'wine bottle'),
  GameProfileBean(["wifi","rainbow"], "wifi", "assets/animations/wifi_normal.png", RectScope(74, 95, 176, 176), "assets/answers/wifi.png", Color(0xff80C4FF),rangeTextColor: Colors.black, userAnswer: 'rainbow'),
  GameProfileBean(["mouth", "banana", "necklace", "canoe", "circle", 'watermelon'], "mouth_crowd", "assets/animations/mouth_crowd_normal.png", RectScope(180, 56, 176, 176), "assets/answers/mouth_crowd.png", Color(0xffFFE5E0), rangeTextColor: Colors.black),
  GameProfileBean(["bowtie"], "bowtie", "assets/animations/bowtie_normal.png", RectScope(52, 132, 255, 255), "assets/answers/bowtie.png", Color(0xffAD7544)),
  GameProfileBean(["camel"], "camel", "assets/animations/camel_normal.png", RectScope(39, 63, 176, 176), "assets/answers/camel.png", Color(0xffDA5050),rangeTextColor: Colors.black),
  GameProfileBean(["crown"], "crown", "assets/animations/crown_normal.png", RectScope(160, 45, 176, 176), "assets/answers/crown.png", Color(0xffFFED76), rangeTextColor: Colors.black),
  GameProfileBean(["drums"], "drums", "assets/animations/drums_normal.png", RectScope(102, 61, 255, 255), "assets/answers/drums.png", Color(0xff47526B), tfResultCount: 8),
  GameProfileBean(["finger"], "finger", "assets/animations/finger_normal.png", RectScope(115, 52, 176, 176), "assets/answers/finger.png", Color(0xffFED9D9),rangeTextColor: Colors.black, tfResultCount: 8),
  GameProfileBean(["cello", 'pear'], "cello", "assets/animations/cello_normal.png", RectScope(69, 39, 255, 255), "assets/answers/cello.png", Color(0xff47526B)),
  GameProfileBean(["hoop", 'circle'], "hoop", "assets/animations/hoop_normal.png", RectScope(30, 221, 176, 176), "assets/answers/hoop.png", Color(0xffB0C1DD),rangeTextColor: Colors.black, userAnswer: 'circle'),
  ///140
  GameProfileBean(["dog"], "dog", "assets/animations/dog_normal.png", RectScope(44, 101, 255, 255), "assets/answers/dog.png", Color(0xffFABB6A),rangeTextColor: Colors.black, tfResultCount: 10),
  GameProfileBean(["envelope"], "envelope", "assets/animations/envelope_normal.png", RectScope(61, 109, 176, 176), "assets/answers/envelope.png", Color(0xffD4F3FF),rangeTextColor: Colors.black),
  GameProfileBean(["flower"], "flower", "assets/animations/flower_normal.png", RectScope(77, 50, 176, 176), "assets/answers/flower.png", Color(0xffFB7F7F)),

  GameProfileBean(["helicopter"], "helicopter", "assets/animations/helicopter_normal.png", RectScope(97, 8, 255, 255), "assets/answers/helicopter.png", Color(0xff84A1B5), answerRectScope: RectScope(89, 3, 239, 416)),
  GameProfileBean(["mailbox"], "mailbox", "assets/animations/mailbox_normal.png", RectScope(102, 155, 255, 255), "assets/answers/mailbox.png", Color(0xffF79999), answerRectScope: RectScope(36, 143, 126, 246)),
  GameProfileBean(["onion"], "onion", "assets/animations/onion_normal.png", RectScope(124, 180, 176, 176), "assets/answers/onion.png", Color(0xffA68BD1), answerRectScope: RectScope(181, 259, 131, 46)),
  GameProfileBean(["hockey puck"], "hockey_puck", "assets/animations/hockey_puck_normal.png", RectScope(12, 255, 176, 176), "assets/answers/hockey_puck.png", Color(0xff333438), answerRectScope: RectScope(56, 352, 56, 36)),
  GameProfileBean(["rake"], "rake", "assets/animations/rake_normal.png", RectScope(100, 142, 246, 246), "assets/answers/rake.png", Color(0xffA1B3D4), answerRectScope: RectScope(120, 146, 203, 257)),
  // GameProfileBean(["hair dryer","mushroom"], "multiple_barbershop", "assets/animations/multiple_barbershop_normal.png", RectScope(25, 78, 176, 176), "assets/answers/multiple_barbershop.png", Color(0xff6EA2FF),
  //     multiAnswers: [
  //       MultipleAnswer(answer: ["mirror","door","skyscraper"], correctEffect: "assets/animations/multiple_barbershop_two_correct.png")
  //     ]),
  // GameProfileBean(["stone","circle","potato"], "multiple_crow_drinks_water", "assets/animations/multiple_crow_drinks_water_normal.png", RectScope(98, 236, 176, 176), "assets/answers/multiple_crow_drinks_water.png", Color(0xffA88F6F),
  //     multiAnswers: [
  //       MultipleAnswer(answer: ["rain"], correctEffect: "assets/animations/multiple_crow_drinks_water_two_correct.png")
  //     ]),


//  GameProfileBean(["toe"], "toe", "assets/animations/toe_normal.png", RectScope(47, 238, 176, 176), "assets/answers/toe.png", Color(0xffffe2c0)),
//  GameProfileBean(["shoe","flip flops"], "shoe", "assets/animations/shoe_normal.png", RectScope(129, 250, 176, 176), "assets/answers/shoe.png", Color(0xffbf8858)),
//  GameProfileBean(["cup", "mug"], "cup", "assets/animations/cup.flr", RectScope(167, 119, 176, 176), "assets/answers/cup.png", Color(0xffFFB616)),
//  GameProfileBean(["wine glass"], "wine_glass", "assets/animations/wine_glass_normal.png", RectScope(92, 162, 255, 255), "assets/answers/wine_glass.png", Color(0xffFF2B73)),
]);

