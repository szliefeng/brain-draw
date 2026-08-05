import 'dart:async';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/game_detective_bean.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/special_buried_point_utils.dart';
import 'package:flutter/cupertino.dart';

class DetectiveLogic {
  DetectiveModel _model;

late   Timer? _tipTimer;
late   Timer? _reChooseTimer;
late   Timer? _completeTimer;
late   Timer _noThanksTimer;

  bool _isComplete = false;

  DetectiveLogic(this._model);

  void startEvent(){
    BuriedPointUtils.instance.gtStartPlay(detectiveMode, 1, _model.level!);
  }

  Future getGameDetectiveBean() async {
    _model.gameDetectiveBean = gameDetectiveList[_model.level! % gameDetectiveList.length];

    _model.peopleChooseModel.logic.init(_model.gameDetectiveBean.peopleSvgPathList, _model.gameDetectiveBean.answerIndex);

    _showDescTipFirst();
  }

  void _showDescTipFirst({Duration duration = const Duration(milliseconds: 350)}) {
    var text = _model.gameDetectiveBean.descList[_model.index].value;
    _delayChangeTipText(text, duration);
  }

  void onHome() {
    if (_isComplete) return;
    FeedbackUtil.click();

    showGameSettingDialog(_model.context!, exitGameCall: (){
      BuriedPointUtils.instance.gtEndPlay("失败", detectiveMode, 1, _model.level!);
      PageConfig.instance.popToHomeDetective(_model.context!);
    });
  }

  void onNext() {
    if (_model.index >= _model.gameDetectiveBean.descList.length - 1) return;

    _model.index++;
    var text = _model.gameDetectiveBean.descList[_model.index].value;
    _delayChangeTipText(text, const Duration(milliseconds: 300));
    _model.refresh();
  }

  void onChoosePeople() {
    _delayChangeTipText(S.of(_model.context!).who_did_it, const Duration(milliseconds: 800));

    _model.detectiveAnimModel.logic.startMoveDownAnim();
  }

  void onComplete(bool status) {
    _isComplete = status;

    _model.tipText = null;
    _model.refresh();

    _model.detectiveAnimModel.logic.startMoveOutAnim();

    //过关
    if (status) {
      BuriedPointUtils.instance.gtEndPlay("完成", detectiveMode, 1, _model.level! + 1);
    }

    _completeTimer?.cancel();
    _completeTimer = Timer(const Duration(milliseconds: 900), () {
      _model.completeStatus = status ? CompleteStatus.SUCCESS : CompleteStatus.FAILURE;
      _model.refresh();
    });
  }

  void onTryAgain(AnimationController controller) async {
    FeedbackUtil.click();

    var result = await showRewarded(_model.context!, '大侦探再试一次', gameMode: detectiveMode);
    if (result) {
      umengEvent(name: 'detective_try_again', map: {'level': '${_model.level! + 1}'});
      _onReChoose(controller);
    }
  }

  //重新挑人
  void _onReChoose(AnimationController controller) async {
    _delayChangeTipText(S.of(_model.context!).who_did_it, const Duration(milliseconds: 800));

    _reverseAnimController(controller).then((value) {
      _model.completeStatus = CompleteStatus.NONE;
      _model.refresh();
    });

    _model.detectiveAnimModel.logic.reverseMoveOutAnim();

    _reChooseTimer?.cancel();
    _reChooseTimer = Timer(const Duration(milliseconds: 500), () {
      _model.peopleChooseModel.logic.onReChoose();
    });
  }

  //重新开始画特征
  void onRestart(AnimationController controller) async {
    umengEvent(name: 'detective_restart', map: {'level': '${_model.level! + 1}'});

    FeedbackUtil.click();

    _reverseAnimController(controller).then((value) {
      _model.completeStatus = CompleteStatus.NONE;
      _model.refresh();
    });

    _model.index = 0;
    _model.refresh();

    _model.detectiveAnimModel.logic.startMoveInAnim();

    _model.detectivePaintBoardModel.logic.restart();

    _noThanksTimer?.cancel();
    _noThanksTimer = Timer(const Duration(milliseconds: 900), () {
      _showDescTipFirst(duration: Duration.zero);
      _model.peopleChooseModel.logic.onReChoose();
      _model.peopleChooseModel.logic.resetScroller();
      _model.detectivePaintBoardModel.logic.unlock();
    });
  }

  Future _reverseAnimController(AnimationController controller) {
    var complete = Completer();

    var statusListener;
    statusListener = (AnimationStatus status) {
      if (status == AnimationStatus.dismissed) {
        controller.removeStatusListener(statusListener);

        complete.complete();
      }
    };

    controller.addStatusListener(statusListener);
    controller.reverse();

    return complete.future;
  }

  void _delayChangeTipText(String text, Duration duration) {
    if (duration == Duration.zero) {
      _model.tipText = text;
      _model.refresh();
      return;
    }

    if (_model.tipText != null) {
      _model.tipText = null;
      _model.refresh();
    }

    _tipTimer?.cancel();
    _tipTimer = Timer(duration, () {
      _model.tipText = text;
      _model.refresh();
    });
  }

  void dispose() {
    _tipTimer?.cancel();
    _tipTimer = null;

    _reChooseTimer?.cancel();
    _reChooseTimer = null;

    _completeTimer?.cancel();
    _completeTimer = null;
  }
}
