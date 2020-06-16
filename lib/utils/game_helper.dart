import 'dart:ui';

import 'package:bestBrain/model/bean/game_profile.dart';

class GameHelper {
  ///原素材的宽
  static final double materialWidth = 334;

  ///原素材的高
  static final double materialHeight = 411;

  ///根据实际屏幕大小转换验证范围
  static RectScope conversionRect(RectScope rectScope, Size size) {
    double scaleX = size.width / materialWidth;
    double scaleY = size.height / materialHeight;
    return RectScope(rectScope.left * scaleX, rectScope.top * scaleY,
        rectScope.width * scaleX, rectScope.height * scaleY);
  }
}
