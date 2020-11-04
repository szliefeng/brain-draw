import 'package:bestBrain/model/provider/internal_ad_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_ad_manager_plugin/flutter_ad_manager.dart';

class InternalAdLogic{
  InternalAdModel _model;

  InternalAdLogic(this._model);

  void onInstall(){
    AdManager.instance.clickAd(ad: _model.adDetailLocal);
  }

  void onClose(){
    Navigator.pop(_model.context);
  }
}