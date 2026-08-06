import 'package:flutter/widgets.dart';

/// 兼容替代已废弃的 flutter_device_type 包（仅保留 isTablet 判断）
class Device {
  static late Device _device;

  static Device get() {
    _device ??= Device._();
    return _device;
  }

  Device._();

  /// 是否平板：与原 flutter_device_type 0.2.0 逻辑保持一致
  bool get isTablet {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final double devicePixelRatio = view.devicePixelRatio;
    final double width = view.physicalSize.width;
    final double height = view.physicalSize.height;
    return devicePixelRatio == 2 && (width >= 1920 || height >= 1920);
  }
}
