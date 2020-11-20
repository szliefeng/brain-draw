import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

extension TabletSizeExtension on num {
  //适配平板  平板上缩放1.5
  double get tws_1_5 => ScreenUtil().setWidth(this) * (Device.get().isTablet ? 1.5 : 1);

  //平板上缩放1.5
  double get ts_1_5 => this * (Device.get().isTablet ? 1.5 : 1);

  //平板上缩放2
  double get ts_2 => this * (Device.get().isTablet ? 2 : 1);

  double get tws_2 => ScreenUtil().setWidth(this) * (Device.get().isTablet ? 2 : 1);

  //适配平板  平板上缩放2  按高来
  double get ths_2 => ScreenUtil().setHeight(this) * (Device.get().isTablet ? 2 : 1);

}


