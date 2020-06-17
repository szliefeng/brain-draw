import 'dart:ui';

import 'package:bestBrain/model/bean/game_profile.dart';
import 'package:flutter/material.dart';

class GameHelper {
  ///原素材的宽
  static final double materialWidth = 334;

  ///原素材的高
  static final double materialHeight = 411;

  ///根据实际屏幕大小转换验证范围
  static RectScope conversionRect(RectScope rectScope, Size size) {
    double scaleX = size.width / materialWidth;
    double scaleY = size.height / materialHeight;
    return RectScope(rectScope.left * scaleX, rectScope.top * scaleY, rectScope.width * scaleX,
        rectScope.height * scaleY);
  }

  ///校验范围，以用户画出的范围中心点和初始的范围区域进行判断，避免用户画到范围之外。
  static bool checkRange(RectScope scope, Offset offset) {
    debugPrint("check Range scope --> ${scope.toString()}");
    if (offset.dx < scope.left + scope.width &&
        offset.dx > scope.left &&
        offset.dy < scope.top + scope.height &&
        offset.dy > scope.top) {
      return true;
    }
    return false;
  }
}
