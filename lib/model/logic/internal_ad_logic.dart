import 'dart:async';

import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

class InternalAdLogic {
  InternalAdModel _model;

late   Timer _timer;

  InternalAdLogic(this._model);

  void init() {
    umengEvent(name: 'showInternal_ad_page', map: {'time': '${_model.seconds}', 'packageName': _model.adDetailLocal.packageName});

    _model.adMobModel.logic.updateAllowBannerStatus(false);
  }

  void startCountdown() {
    _model.time = _model.seconds;

    if (_model.seconds < 0) {
      _model.showClose = true;
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      _model.time--;

      if (_model.time == 0) {
        _model.showClose = true;
        timer?.cancel();
      }

      _model.refresh();
    });
  }

  void onInstall() {
    umengEvent(name: 'internal_ad_go_play', map: {'time': '${_model.seconds}', 'packageName': _model.adDetailLocal.packageName});

    AdManager.instance.clickAd(ad: _model.adDetailLocal);
  }

  void onClose() {
    Navigator.pop(_model.context!);
  }

  void dispose() {
    _timer?.cancel();
    _model.adMobModel.logic.updateAllowBannerStatus(true);
  }
}
