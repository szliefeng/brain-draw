import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/cupertino.dart';

class JailLogic {
  JailModel _model;

  JailLogic(this._model);

  void onHome() {
    FeedbackUtil.click();

    showGameSettingDialog(_model.context!, exitGameCall: (){
      PageConfig.instance.popToHomeDetective(_model.context!);
    });
  }

  void onNextCase() async {
    FeedbackUtil.click();

    await showInterstitial(_model.context!, '大侦探下一个案件');
    Navigator.pop(_model.context!);
  }
}
