import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_umplus/flutter_umplus.dart';

const appid_android = '5ea27cdc895cca4d4c000038';
const appid_ios = '5e2010f27d0a8201aad40ee3';

initUmeng() {
  FlutterUmplus.init(
    Platform.isIOS ? appid_ios : appid_android,
    channel: Platform.isIOS ? 'AppStore' : 'Google',
    reportCrash: true,
    logEnable: false,
    encrypt: true,
  );
}

umengEvent({@required String name, String label, VoidCallback onNext}) {
  assert(name != null);

  debugPrint('---->   um event name:$name label:$label');

  FlutterUmplus.event(name, label: label);

  if (onNext != null) onNext();
}

startLevel(String level) {
  assert(level != null);

  FlutterUmplus.startLevel(level);
}

finishLevel(String level) {
  assert(level != null);

  FlutterUmplus.finishLevel(level);
}

failLevel(String level) {
  assert(level != null);

  FlutterUmplus.failLevel(level);
}
