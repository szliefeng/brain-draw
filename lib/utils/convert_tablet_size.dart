import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';

double convertTabletScale(double number, {double scale = 2.0}) {
  return Device.get().isTablet ? number * scale : number;
}

//手机按宽360适配  平板按宽720适配 同时 平板上还缩放scale
double convertTableWidth(BuildContext context, double number, {double scale = 1.5}) {
  var width = number / convertTabletScale(360, scale: 2) * MediaQueryData.fromWindow(window).size.width;

  return convertTabletScale(width, scale: scale);
}

//手机按宽360适配  平板按宽720适配
double convertWidth(BuildContext context, double number) {
  var width = number / convertTabletScale(360, scale: 2) * MediaQueryData.fromWindow(window).size.width;

  return width;
}
