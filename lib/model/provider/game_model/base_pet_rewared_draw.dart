import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/base_normal_draw.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class BasePetRewardedDraw extends BaseDrawGame {
  PetRewardedLevelBean petLevelBean;

  PetRewardedLevelModel petRewardedLevelModel;

  @override
  void initContext(BuildContext context) {
    super.initContext(context);
    this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
  }

  @override
  void loadGameResources() {
    hintCount = hintCountConfig;

    petLevelBean = petRewardedList[level];
    gameProfile = petRewardedList[level].profileBean;
    umentTag = gameProfile.umentTag;
    super.loadGameResources();
  }

  @override
  void answerCorrect() {
    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;

    clearPaintBoard();
    gameDrawAnswerModel.clearTitleExplain();
    model.refresh();

    petRewardedLevelModel.passPetLevel(petLevelBean.petName);
  }

  @override
  int get gameMode => petRewardedLevelMode;

  @override
  bool get isNewLevel => true;

  @override
  void hintSuccess() {
    super.hintSuccess();
    umengEvent(name: "game_skip_success", label: "${level + 1}_${umentTag}_${3 - hintCount}");

    petRewardedLevelModel.passPetLevel(petLevelBean.petName);
    nextLevel();
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    var sp = await SpUtil.instance;
    var custom = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    //恢复默认配置，并且加载下一关的数据
    hintCount = hintCountConfig;
    gameStatus = GameStatus.normal;
    clearPaintBoard();
    paintBoardModel.lock = false;
    multipleAnswerModel.clearMultipleAnswer();

    model.baseDraw = BaseNormalDraw()
      ..initContext(context)
      ..setGameModel(model)
      ..startGame(custom)
      ..loadGameResources();
  }
}
