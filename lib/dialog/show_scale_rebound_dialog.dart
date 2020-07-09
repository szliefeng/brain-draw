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
    animType: DialogAnimType.scale,
    curve: rebound,
    alignment: alignment,
    transitionDuration: const Duration(milliseconds: 350),
    builder: builder,
  );
}
