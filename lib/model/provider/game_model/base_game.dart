import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/bean/rich_text_data.dart';
import 'package:bestBrain/model/provider/game_model/base_game_interface.dart';
import 'package:bestBrain/model/provider/game_model/erase_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_help_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_like_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/pet_rewared_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/story_draw_impl.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:bestBrain/utils/statistical_one_day_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

abstract class BaseGame implements BaseGameInterface {
late   GameHelpModel gameHelpModel;

late   RemoteConfigModel remoteConfigModel;

late   GameLevelTitleModel gameLevelTitleModel;

late   GameLikeModel gameLikeModel;

late   GameModel model;

late   PetModel petModel;

  ///关卡
  int level = 0;

  ///提示次数。
  int hintCount = hintCountConfig;

  /// 当前玩的这一关的bean
  late BaseGameBean baseBean;

  /// 安全获取当前关卡 bean；资源尚未加载完成时返回 null，避免抛 LateInitializationError
  BaseGameBean? get baseBeanOrNull {
    try {
      return baseBean;
    } catch (_) {
      return null;
    }
  }

  String umentTag = "";

  GameStatus gameStatus = GameStatus.normal;

late   BuildContext context;

  ///当前游戏模式
  int get gameMode;

  //是否是 没玩过的关卡
  bool isNewLevel = false;

  ///是否继续玩 0表示是，1表示不是
  int get isContinue => isNewLevel ? 1 : 0;

  ///游戏状态是否成功
  bool get isCorrect => gameStatus == GameStatus.correct;

  bool get isAllPassCustoms => false;

  static BaseGame createFactory(int gameMode) {
    switch (gameMode) {
      case normalMode:
        return NormalDrawImpl();
        break;
      case storyMode:
        return StoryDrawImpl();
        break;
      case petRewardedLevelMode:
        return PetRewardedDrawImpl();
        break;
      case eraseMode:
        return EraseDrawImpl();
        break;
      default:
        return NormalDrawImpl();
    }
  }

  @override
  void initContext(BuildContext context) {
    this.context = context;
    this.gameHelpModel = Provider.of<GameHelpModel>(context, listen: false);
    this.remoteConfigModel = Provider.of<RemoteConfigModel>(context, listen: false);
    this.gameLevelTitleModel = Provider.of<GameLevelTitleModel>(context, listen: false);
    this.gameLikeModel = Provider.of<GameLikeModel>(context, listen: false);
    this.petModel = Provider.of<PetModel>(context, listen: false);
  }

  setGameModel(GameModel model) {
    this.model = model;
  }
  
  ///下一个关卡
  @override
  void nextLevel() async {}

  @override
  void endGame() {}

  @override
  void restartGame() async {}

  @override
  void startGame(int level) {
    this.level = level;
  }

  @override
  void loadGameResources() {}

  void answerCorrect();
  
  void usingTips();

  ///关卡失败时进行关卡统计
  void failLevelDotEvent() {
    if (!isCorrect) {
      umengFailLevel(umentTag);
      BuriedPointUtils.instance.gtEndPlay("失败", gameMode, isContinue, level);
      analyticsEvent(name: 'level_end', map: {'level_name': umentTag, 'success': 'fail'});
    }
    remoteConfigModel.cancel();
  }

  ///关卡成功时进行关卡统计
  void successLevelDotEvent() {
    umengFinishLevel(umentTag);
    StatisticalOneDayUtils.instance.addPassLevelCount();
    remoteConfigModel.cancel();
    Provider.of<GlobalModel>(context, listen: false).logic.addInterstitialLevelCount(remoteConfigModel.showInterstitialAfterLevel);
  }

  // 判断宠物下次升级
  void checkPetDecorationNextUpgrade(){
    if(petModel.isDecorationMax) return;

    var nextUpgradeLevel = petModel.logic.decorationLevel2PetLevel(petModel.decorationLevel + 1);
    if(nextUpgradeLevel <= 0) return;

    debugPrint('_checkPetDecorationNextUpgrade  level: $level  nextUpgradeLevel: $nextUpgradeLevel');

    if(level == nextUpgradeLevel - 5){
      gameLevelTitleModel.showPetTipText([RichTextData(S.of(context).pass_level_new_clothes_tip_before), RichTextData(S.of(context).numberPass(5)), RichTextData(S.of(context).pass_level_new_clothes_tip_after)]);
    }
  }
}
