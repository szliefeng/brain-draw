import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';

class NotificationNext extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      R.assetsImagesIcNotificationNext,
      width: convertWidth(context, 37),
      height: convertWidth(context, 47),
    );
  }
}
