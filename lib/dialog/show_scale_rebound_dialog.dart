import 'package:bestBrain/dialog/show_anim_dialog.dart';
import 'package:flutter/material.dart';

const Curve rebound = const ElasticOutCurve(1.2);

Future showScaleReboundDialog({
  @required BuildContext context,
  @required String routeName,
  WidgetBuilder builder,
  Alignment alignment = Alignment.center
}) {
  return showAnimDialog(
    context: context,
    routeName: routeName,
    alignment: alignment,
    animType: DialogAnimType.scaleReverseFade,
    curve: const ElasticOutCurve(1.2),
    transitionDuration: const Duration(milliseconds: 400),
    reverseTransitionDuration: const Duration(milliseconds: 200),
    builder: builder,
  );
}
