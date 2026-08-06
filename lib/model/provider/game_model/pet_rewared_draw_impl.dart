import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/provider/game_model/base_draw_game.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/image_cache_utils.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PetRewardedDrawImpl extends BaseDrawGame {
late   PetRewardedLevelBean petLevelBean;

late   PetRewardedLevelModel petRewardedLevelModel;

  @override
  void initContext(BuildContext context) {
    super.initContext(context);
    this.petRewardedLevelModel = Provider.of<PetRewardedLevelModel>(context, listen: false);
  }

  @override
  void loadGameResources() {
    clearMemoryImageCache();

    hintCount = hintCountConfig;

    petLevelBean = petRewardedList[level];
    baseBean = petRewardedList[level].profileBean!;
    umentTag = gameProfile.umentTag;
    super.loadGameResources();
  }

  @override
  void answerCorrect() {
    paintBoardModel.lock = true;
    hintCount = hintCountConfig;
    gameStatus = GameStatus.correct;
    FeedbackUtil.pass();

    clearPaintBoard();
    gameLevelTitleModel.clearLevelTitle();
    gameLevelTitleModel.loadEndTitle();
    model.refresh();

    petRewardedLevelModel.passPetLevel(petLevelBean.petName!);
    gameLevelTitleModel.showLookNewPetTip();
  }

  @override
  int get gameMode => petRewardedLevelMode;

  @override
  bool get isNewLevel => true;

  @override
  void skipSuccess() {
    umengEvent(name: "game_skip_success", label: "${level + 1}_${umentTag}_${3 - hintCount}");

    petRewardedLevelModel.passPetLevel(petLevelBean.petName!);
    nextLevel();
  }

  @override
  void nextLevel() async {
    super.nextLevel();
    PageConfig.instance.popToHomeUnLockPetLocation(context);
  }
}
