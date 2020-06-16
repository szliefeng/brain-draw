import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

//设置亮色主题， 文字和图标显示深色
setLightStatusBar() {
  if (Platform.isAndroid) {
    SystemUiOverlayStyle light = SystemUiOverlayStyle(
      systemNavigationBarColor: Color(0xFF000000),
      systemNavigationBarDividerColor: null,
      statusBarColor: Colors.black,
      systemNavigationBarIconBrightness: Brightness.light,
      statusBarIconBrightness: Brightness.light,
      statusBarBrightness: Brightness.dark,
    );
    SystemChrome.setSystemUIOverlayStyle(light);
  }
}

//设置深色主题， 文字和图标显示亮色
setDarkStatusBar() {
  if (Platform.isAndroid) {
    SystemUiOverlayStyle systemUiOverlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.black,
      //状态栏文字图标黑色
      statusBarBrightness: Brightness.dark,
      statusBarIconBrightness: Brightness.light,
    );
    SystemChrome.setSystemUIOverlayStyle(systemUiOverlayStyle);
//    SystemChrome.setEnabledSystemUIOverlays([]);
  }
}
