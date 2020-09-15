import 'dart:async';

import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:oktoast/oktoast.dart';

class DetectiveLogic {
  DetectiveModel _model;

  Timer _tipTimer;
  Timer _reChooseTimer;
  Timer _completeTimer;
  Timer _noThanksTimer;

  bool _isComplete = false;

  DetectiveLogic(this._model);

  Future getClueData() async {
    //模拟 获取当前关卡的线索
    await Future.delayed(const Duration(milliseconds: 50));

    _model.clueList = [
      '特征描述1',
      '特征描述2',
      '特征描述3',
    ];

    _showClueTipFirst();
  }

  void _showClueTipFirst({Duration duration = const Duration(milliseconds: 300)}) {
    _delayChangeTipText(_model.clueList[_model.index], duration);
  }

  void onHome() {
    if(_isComplete) return;

    showGameSettingDialog(_model.context, exitGameCall: () {});
  }

  void onNext() {
    if (_model.index >= _model.clueList.length - 1) return;

    _model.index++;
    _delayChangeTipText(_model.clueList[_model.index], const Duration(milliseconds: 300));
    _model.refresh();
  }

  void onChoosePeople() {
    _delayChangeTipText('是谁干的  4', const Duration(milliseconds: 800));

    _model.peopleChooseModel.logic.init(_model.clueList);

    _model.detectiveAnimModel.logic.startMoveDownAnim();
  }

  void onComplete(bool status) {
    _isComplete = status;

    _model.tipText = null;
    _model.refresh();

    _model.detectiveAnimModel.logic.startMoveOutAnim();

    _completeTimer?.cancel();
    _completeTimer = Timer(const Duration(milliseconds: 900), () {
      _model.completeStatus = status ? CompleteStatus.SUCCESS : CompleteStatus.FAILURE;
      _model.refresh();
    });
  }

  void onTryAgain(AnimationController controller) async {
    // var result = await showRewarded(_model.context);
    // if(result){
    //   _onReChoose(controller);
    // }

    showToast('看广告');
    _onReChoose(controller);
  }

  //重新挑人
  void _onReChoose(AnimationController controller) async {
    _delayChangeTipText('是谁干的  4', const Duration(milliseconds: 800));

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
      _showClueTipFirst(duration: Duration.zero);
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

    _model.tipText = null;
    _model.refresh();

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
