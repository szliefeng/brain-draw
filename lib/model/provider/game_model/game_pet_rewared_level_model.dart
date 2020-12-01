import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/bean/pet_rewarded_level_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:dio/dio.dart';

class GamePetRewardedLevelModel {
  GamePetRewardedLevelModel(this._model);

  GameModel _model;

  PetRewardedLevelBean petLevelBean;

  void loadGameProfile() {
    _model.changeTutorial(false);
  }

  void answerCorrect() async {
    _model.paintBoardModel.lock = true;
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.correct;

    _model.clearPaintBoard();
    _model.gameDrawAnswerModel.clearTitleExplain();
    _model.refresh();

    _model.petRewardedLevelModel.passPetLevel(petLevelBean.petName);
  }

  void skipSuccess() async {
    //打点
    umengEvent(
        name: "game_skip_success", label: "${_model.customsPass + 1}_${_model.umentTag}_${3 - _model.hintCount}");

    _model.petRewardedLevelModel.passPetLevel(petLevelBean.petName);
    nextLevel();
  }

  Future nextLevel() async {
    var sp = await SpUtil.instance;
    var custom = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;

    //恢复默认配置，并且加载下一关的数据
    _model.hintCount = hintCountConfig;
    _model.gameStatus = GameStatus.normal;
    _model.clearPaintBoard();
    _model.paintBoardModel.lock = false;
    _model.multipleAnswerModel.clearMultipleAnswer();
    _model.loadGameProfile(level: custom, mode: normalMode);
  }

  void dispose() {
    _model = null;
  }
}
