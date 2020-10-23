import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/level_list_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/feedback_util.dart';

class LevelListLogic {
  LevelListModel _model;

  LevelListLogic(this._model);

  void getSpecialLevel() {
    _model.specialLevels = _model.remoteConfigModel.rewardLevelList;
  }

  Future getCustomPass() async {
    var sp = await SpUtil.instance;
    _model.customPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
  }

  void jumpPosition() {
    var width = _model.globalKey.currentContext.size.width;
    _model.controller?.jumpTo(max((((_model.customPass) / 3 - 1).floor().toDouble()) * ((width - 27 - 16 - 20) / 300 * 86 + 13), 0));
    _model.isGoJump = true;
  }

  void onUpdate() async {
    await getCustomPass();
    jumpPosition();

    _model.refresh();
  }

  void clickLevelItem(int index) async {
    if (index <= _model.customPass) {
      FeedbackUtil.click();

      int gameMode = normalMode;
      if (gameNormalList[index] is GameBallsBean) {
        gameMode = ballsMode;
      }

      PageConfig.instance.startGamePage(_model.context, selectLevel: index, gameMode: gameMode, startGameMode: normalMode);
    }
  }
}
