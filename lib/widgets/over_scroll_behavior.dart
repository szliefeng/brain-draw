import 'package:flutter/material.dart';

///移除ListView在Android上的水波纹
class OverScroll extends StatelessWidget {
  final Widget child;

  OverScroll({required this.child});

  @override
  Widget build(BuildContext context) {
    return ScrollConfiguration(
      behavior: _OverScrollBehavior(),
      child: child,
    );
  }
}

class _OverScrollBehavior extends ScrollBehavior {
  @override
  Widget? buildViewportChrome(BuildContext context, Widget child, AxisDirection axisDirection) {
    switch (getPlatform(context)) {
      case TargetPlatform.iOS:
        return child;
      case TargetPlatform.android:
      case TargetPlatform.fuchsia:
        return GlowingOverscrollIndicator(
          child: child,
          //不顯示頭部水波紋
          showLeading: false,
          //不顯示尾部水波紋
          showTrailing: false,
          axisDirection: axisDirection,
          color: Theme.of(context).colorScheme.secondary,
        );
      default:
        break;
    }
    return null;
  }
}
