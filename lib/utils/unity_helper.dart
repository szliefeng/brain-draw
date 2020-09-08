import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_unity/flutter_unity.dart';

typedef UpdateLevelTitle(String title);
typedef Error(String error);

const String TYPE_SET_LEVEL_TITLE = "setLevelTitle";
const String TYPE_COMPLETE = "complete";
const String TYPE_ERROR_MESSAGE = "errorMessage";
const String TYPE_SHOW = "show";

class UnityHelper {
  UnityViewController _unityViewController;

  VoidCallback _onCreate;
  VoidCallback _onSuccess;
  UpdateLevelTitle _onUpdateLevelTitle;
  Error _onError;
  VoidCallback _onShow;

  UnityHelper({
    @required VoidCallback onCreate,
    @required VoidCallback onSuccess,
    @required UpdateLevelTitle onUpdateLevelTitle,
    Error onError,
    @required VoidCallback onShow,
  })  : this._onCreate = onCreate,
        this._onSuccess = onSuccess,
        this._onUpdateLevelTitle = onUpdateLevelTitle,
        this._onError = onError,
        this._onShow = onShow;

  void onCreate(UnityViewController controller) {
    debugPrint('unity create');
    _unityViewController = controller;

    _onCreate?.call();
  }

  void onMessage(UnityViewController controller, String message) {
    debugPrint('unity message: $message');

    var map = json.decode(message);
    var type = map['type'];
    var data = json.decode(map['data']);

    debugPrint('type: $type');
    debugPrint('data: $data');

    switch (type) {
      case TYPE_SET_LEVEL_TITLE:
        _onUpdateLevelTitle?.call(data['title']);
        break;
      case TYPE_COMPLETE:
        _onSuccess?.call();
        break;
      case TYPE_ERROR_MESSAGE:
        debugPrint('unity error $data');
        _onError?.call(data);
        break;
      case TYPE_SHOW:
        _onShow?.call();
        break;
    }
  }

  void setLanguage(String language){
    _unityViewController?.send('GameManager', 'SetLanguage', json.encode({'language': language}));
  }

  void startLevel(String levelId, {bool tip = false}) {
    _unityViewController?.send('GameManager', 'StartLevel', json.encode({'levelId': levelId, 'tipStatus': tip}));
  }

  void nextLevel(String levelId, {bool tip = false}) {
    _unityViewController.send('GameManager', 'NextLevel', json.encode({'levelId': levelId, 'tipStatus': tip}));
  }

  void reset(String levelId) {
    _unityViewController?.send('GameManager', 'Reset', json.encode({'levelId': levelId}));
    }
  
  void setTipStatus({bool tip = true}){
    _unityViewController?.send('GameManager', 'SetLevelTipStatus', json.encode({'tipStatus': tip}));
  }
}
