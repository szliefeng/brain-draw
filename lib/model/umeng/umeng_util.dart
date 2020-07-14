import 'dart:io';

import 'package:bestBrain/config/build_config.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_umplus/flutter_umplus.dart';

const appid_android = '5ef2f6c8895cca02380001b2';
const appid_ios = '5ef2f6e00cafb233420000d8';

initUmeng() {
  FlutterUmplus.init(
    Platform.isIOS ? appid_ios : appid_android,
    channel: Platform.isIOS ? 'AppStore' : 'Google',
    reportCrash: true,
    logEnable: inProduction ? false : true,
    encrypt: true,
  );
}

umengEvent({@required String name, String label, VoidCallback onNext}) {
  assert(name != null);

  debugPrint('---->   um event name:$name label:$label');

  FlutterUmplus.event(name, label: label);

  if (onNext != null) onNext();
}

