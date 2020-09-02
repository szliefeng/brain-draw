import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/utils/unity_helper.dart';
import 'package:flutter/material.dart';
import 'package:oktoast/oktoast.dart';

const String TYPE_SET_LEVEL_TITLE = "setLevelTitle";
const String TYPE_COMPLETE = "complete";
const String TYPE_ERROR_MESSAGE = "errorMessage";

class BallsLevelModel {
  GameModel _model;

  UnityHelper unityHelper;

  var _levelList = [
    'Level_1',
    'Level_2',
    'Level_3',
    'Level_4',
    'Level_5',
    'Level_6',
  ];
  var _index = 0;

  BallsLevelModel(this._model) {
    unityHelper = UnityHelper(
      onCreate: () => unityHelper.startLevel(_levelList[_index]),
      onSuccess: answerCorrect,
      onUpdateLevelTitle: loadingLevelTitle,
    );
  }

  void loadGameProfile() {
    _model.changeTutorial(false);
  }

  ///加载标题
  void loadingLevelTitle(String title) {
    debugPrint('loadingLevelTitle  $title');
    _model.gameDrawAnswerModel.titleExplain = title;
    _model.refresh();
    debugPrint("balls loading LevelTitle");
  }

  ///底部按钮清除
  void bottomClear() {
    debugPrint("balls clear");
    unityHelper.reset(_levelList[_index]);
  }

  ///提示成功
  void hintSuccess() {
    debugPrint("hintSuccess");
    nextLevel();
  }

  ///下一关
  void nextLevel() {
    debugPrint("nextLevel");

    _model.hintCount = ballsCountConfig;
    _model.gameStatus = GameStatus.normal;
    _model.loadGameProfile(level: _model.customsPass + 1);

    if (_index > _levelList.length - 1) {
      showToast('没有了');
      return;
    }
    _index++;
    unityHelper.nextLevel(_levelList[_index]);
  }

  ///回答正确
  void answerCorrect() async {
    _model.gameStatus = GameStatus.correct;
    _model.refresh();
    debugPrint("answerCorrect");
  }
}
