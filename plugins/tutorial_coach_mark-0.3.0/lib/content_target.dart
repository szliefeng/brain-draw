import 'package:flutter/widgets.dart';

class ContentTarget {
  final Alignment align;
  final Widget? child;

  ContentTarget({this.align = Alignment.center, this.child})
      : assert(child != null);

  @override
  String toString() {
    return 'ContentTarget{align: $align, child: $child}';
  }
}
