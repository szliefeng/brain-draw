import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/share_dialog.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/base_game.dart';
import 'package:bestBrain/model/provider/game_model/erase_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_scene_switch_model.dart';
import 'package:bestBrain/model/provider/game_model/multi_mode_helper.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/provider/home_pet_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/random_level_list.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:provider/provider.dart';

class GameModel with ChangeNotifier {
  static final GlobalKey gameEffectKey = GlobalKey();

  /// game_main_container的大小和坐标
  Rect? gameContainerRect;

  ///提示次数。
  int get hintCount => baseGame.hintCount;

  GameProfileBean? get gameProfile => baseDrawGame()?.gameProfileOrNull;

  EraseBean? get eraseBean => eraseDrawImpl()?.eraseBeanOrNull;

  String get umentTag => baseGame.umentTag;

  BuildContext context;

  //是否是 没玩过的关卡
  bool get isNewLevel => baseGame.isNewLevel;

  ///是否继续玩 0表示是，1表示不是
  int get isContinue => baseGame.isContinue;

  int get customsPass => baseGame.level;

  int get gameMode => baseGame.gameMode;

  bool get isEraseMode => gameMode == eraseMode;

late   BaseGame baseGame;

  BaseDrawGame? baseDrawGame() {
    if (baseGame is BaseDrawGame) {
      return baseGame as BaseDrawGame;
    }
    return null;
  }

  NormalDrawImpl? normalDrawImpl() {
    if (baseGame is NormalDrawImpl) {
      return baseGame as NormalDrawImpl;
    }
    return null;
  }

  EraseDrawImpl? eraseDrawImpl() {
    if (baseGame is EraseDrawImpl) {
      return baseGame as EraseDrawImpl;
    }
    return null;
  }

late   GameSceneSwitchModel switchModel;

late   MultiModeHelper multiModeHelper;

  ///宠物是否离开
  bool isPetLeaving = false;

  GameModel(this.context, {int? selectLevel, int? gameMode}) {
    switchModel = Provider.of<GameSceneSwitchModel>(context, listen: false);
    switchModel.status = SwitchSceneStatus.none;
    multiModeHelper = MultiModeHelper();

    var mode = gameMode;

    if (gameMode == normalMode) {
      var bean = RandomLevelList.getInstance().getGameBean(selectLevel!);
      if (bean is GameMultiModeBean) {
        multiModeHelper.initData(true, bean: bean);
        bean = (bean as GameMultiModeBean).list[0];
      }
      if (bean is EraseBean) {
        mode = eraseMode;
      }
    }
    switchBaseGame(mode!, selectLevel!);
    checkPetLeaving(selectLevel!);
  }

  void loadGameContainerRect() {
    if(gameContainerRect != null) return;

    Future.delayed(Duration.zero, (){
      RenderBox box = gameEffectKey.currentContext!.findRenderObject() as RenderBox;
      var offset = box.localToGlobal(Offset.zero);
      var size  = box.size;
      gameContainerRect = Rect.fromLTWH(offset.dx, offset.dy, size.width, size.height);

      refresh();
    });
  }

  void switchBaseGame(int gameMode, int level) {
    baseGame = BaseGame.createFactory(gameMode);
    baseGame
      ..initContext(context)
      ..setGameModel(this)
      ..startGame(level)
      ..loadGameResources();
  }

  ///底部清除按钮
  void onBottomClear() {
    baseDrawGame()!.clear!();
  }

  void onShare(BuildContext context) {
    FeedbackUtil.click();
    final baseBean = baseGame.baseBeanOrNull;
    if (baseBean == null) return;
    var bean;
    if (baseBean is GameMultiModeBean) {
      bean = baseBean.list[0];
    } else {
      bean = baseBean;
    }
    showShareDialog(context, gameBean: bean, umentTag: umentTag);
  }

  ///返回按钮
  void onTopBack() {
    umengEvent(name: "game_back");
    FeedbackUtil.click();
    baseGame.failLevelDotEvent();
    if (gameMode == petRewardedLevelMode && baseGame.isCorrect) {
      PageConfig.instance.popToHomeUnLockPetLocation(context);
    } else {
      PageConfig.instance.popToHomeFromGame(context);
    }
  }

  ///使用提示
  void usingTips() {
    baseGame.usingTips();
  }

  ///下一个关卡
  void nextLevel() async {
    baseGame.nextLevel();
  }

  void onAnswerTip() {
    if (!isEraseMode) {
      umengEvent(name: 'game_answer_tip', map: {'level': umentTag});
      baseGame.gameLevelTitleModel.showAreaTips();
    }
  }

  ///检查宠物是否离开
  Future checkPetLeaving(int selectLevel) async {
    var sp = await SpUtil.instance;
    var level = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    var sceneLevel = sp.getInt(SharedPreferencesKeys.sceneLevel) ?? 0;
    //从第17关开始
    if (level > 16) {
      var scene = Provider.of<PetModel>(context, listen: false).logic.level2SceneLevel(level);

      debugPrint('scene: $scene  sceneLevel: $sceneLevel level: $level selectLevel: $selectLevel');
      if (sceneLevel < scene) {
        if (selectLevel == level && selectLevel > 6 && (selectLevel - 6) % 10 == 0) {
          var preScene = Provider.of<PetModel>(context, listen: false).logic.level2SceneLevel(level - 10);
          if (sceneLevel < preScene) {
            isPetLeaving = true;
            notifyListeners();
          } else {
            isPetLeaving = false;
          }
        } else {
          isPetLeaving = true;
          notifyListeners();
        }
      }
    }
  }

  void petLeaving() {
    isPetLeaving = true;
    notifyListeners();
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    multiModeHelper.dispose();
    super.dispose();
  }
}
