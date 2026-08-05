import 'package:flutter/animation.dart';

/// 兼容替代已废弃的 supercharged 包（项目实际只用到以下扩展）
extension SuperchargedNumExtension on num {
  Tween<double> tweenTo(num target) =>
      Tween<double>(begin: toDouble(), end: target.toDouble());
}

extension SuperchargedTweenExtension<T extends Object?> on Tween<T> {
  Animatable<T> curved(Curve curve) => CurveTween(curve: curve).chain(this);
}

/// Duration 便捷构造扩展（替代 supercharged 的 int.seconds / int.milliseconds 等）
extension SuperchargedDurationExtension on int {
  Duration get milliseconds => Duration(milliseconds: this);

  Duration get seconds => Duration(seconds: this);

  Duration get minutes => Duration(minutes: this);

  Duration get hours => Duration(hours: this);
}
