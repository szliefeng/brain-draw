import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';

class CommonLevelModel {
  GameModel _model;

  CommonLevelModel(this._model);

  void loadGameProfile() {
    _model.gameLevelTitleModel.initTitleData();
    _model.gameDrawTipModel.initStrokeNum();

    if (_model.gameMode == normalMode) {
      _model.gameTimingModeModel.resetTimingLevelTitle(_model.context, _model.customsPass, _model.isNewLevel);
      _model.gameLevelTitleModel.resetHideLevelTitle();
    }

    if (!_model.gameProfile.isErase) {
      //设置画笔颜色
      _model.paintBoardModel.color = _model.gameProfile.drawColor;
      _model.refresh();

      _model.gameDrawTipModel.noOperationShake(onNext: () {
        _model.gameLevelTitleModel.showLookNewPetTip();

        _model.gameStatus = GameStatus.error;
        _model.refresh();
      });

      //加载范围框
      _model.gameDrawAnswerModel.loadRangeBoxImage(_model.gameProfile, _model.context);
    }
    _model.gameDrawAnswerModel.loadTitleExplain(_model.gameProfile, _model.context);

    //事件
    FlutterUmplus.startLevel("${_model.umentTag}");

    _model.gameLikeModel.hasLike(_model.umentTag);
  }

  void answerCorrectLocationError() {
    umengEvent(name: "answer_correct_but_range_error", label: _model.umentTag);
    _model.gameLevelTitleModel.answerCorrectRangeError();
    if (!Provider.of<GlobalModel>(_model.context, listen: false).isNotQuietCartoon) {
      _model.gameDrawTipModel.showDrawTip(DrawTipStatus.correctButLocationWrong);
    }
    _model.gameStatus = GameStatus.error;
    _model.refresh();
  }

  void answerError(List result, List allResult) {
    _model.gameLevelTitleModel.answerError(result, allResult, _model);
    if (!Provider.of<GlobalModel>(_model.context, listen: false).isNotQuietCartoon) {
      _model.gameDrawTipModel.showDrawTip(DrawTipStatus.wrong);
    }
    _model.gameStatus = GameStatus.error;
    _model.refresh();
  }

  void hintSuccess() {
    ///去掉奖励label的显示
    _model.remoteConfigModel.cancel();
    _model.gameDrawAnswerModel.refresh();

    //提示成功后，状态不应该标注为错误，并且应该取消当前这次识别
    _model.gameStatus = GameStatus.normal;
    _model.paintBoardModel.cancelDetectImage();
    _model.refresh();

    //提示机会已经用完，此时清除用户画板。
    if (_model.hintCount == 0) {
      _model.clearPaintBoard();
      //跳过下一关
      debugPrint("跳过下一关");
      _model.successLevelDotEvent();
    }
  }

  void bottomClear(BuildContext context, FlareControls controls) {
    if (_model.normalLevelModel.isShowTutorial) {
      return;
    }

    umengEvent(name: "game_Clear", label: "${_model.customsPass}");
    _model.gameDrawTipModel.cancelNoOperationTimer();
    _model.gameDrawTipModel.initStrokeNum();
    _model.gameLevelTitleModel.initTitleData();
    _model.gameStatus = GameStatus.normal;
    _model.clearPaintBoard();
    _model.refresh();
    controls.play("xiangpica", mixSeconds: 0.0);
  }

  void dispose() {
    _model = null;
  }
}
