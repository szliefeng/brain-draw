import 'package:flutter/cupertino.dart';
import 'package:flutter_device_type/flutter_device_type.dart';

double convertTabletScale(double number, {double scale = 2.0}) {
  return Device.get().isTablet ? number * scale : number;
}

double convertTableWidth(BuildContext context, double number, {double scale = 1.5}) {
  var width = number / convertTabletScale(360) * MediaQuery.of(context).size.width;

  return convertTabletScale(width, scale: scale);
}
