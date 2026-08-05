import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/device_util.dart';

double get safetyHeight => ScreenUtil().screenHeight - ScreenUtil().statusBarHeight - (Device.get().isTablet ? 100 : 50);

double get safeWidth => ScreenUtil().screenWidth;

double get bottomAdHeight => Device.get().isTablet ? 100 : 58;

double get safeTopHeight => ScreenUtil().statusBarHeight;