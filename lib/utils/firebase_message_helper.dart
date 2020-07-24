import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';

class FirebaseMessageHelper {
  static FirebaseMessageHelper get instance => _getInstance();

  static FirebaseMessageHelper _instance;

  static FirebaseMessageHelper _getInstance() {
    if (_instance == null) {
      _instance = FirebaseMessageHelper._();
    }
    return _instance;
  }

  FirebaseMessageHelper._() {
    initFireBaseMessage();
  }

  final FirebaseMessaging _firebaseMessaging = FirebaseMessaging();

  FirebaseMessaging get firebaseMessaging => _firebaseMessaging;

  void initFireBaseMessage() {
    _firebaseMessaging.configure(
      onMessage: (Map<String, dynamic> message) async {
        debugPrint("onMessage: $message");
        umengEvent(name: "message_onMessage");
      },
      onLaunch: (Map<String, dynamic> message) async {
        debugPrint("onLaunch: $message");
        umengEvent(name: "message_onLaunch");
      },
      onResume: (Map<String, dynamic> message) async {
        debugPrint("onResume: $message");
        umengEvent(name: "message_onResume");
      },
    );
    _firebaseMessaging
        .requestNotificationPermissions(const IosNotificationSettings(sound: true, badge: true, alert: true));
    _firebaseMessaging.onIosSettingsRegistered.listen((IosNotificationSettings settings) {
      debugPrint("Settings registered: $settings");
    });
//    _firebaseMessaging.getToken().then((value) => debugPrint("token --> $value"));
  }
}
