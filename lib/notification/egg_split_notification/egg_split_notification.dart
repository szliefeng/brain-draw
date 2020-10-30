import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/notification/notification_bg.dart';
import 'package:bestBrain/notification/notification_next.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';

void showEggSplitNotification(
  BuildContext context, {
  @required String umengKey,
  Map<String, String> umengMap,
  @required String image,
  @required int level,
  Duration duration = const Duration(seconds: 5),
}) {
  showNotification(
    context,
    umengKey: umengKey,
    umengMap: umengMap,
    onTapChild: NotificationNext(),
    builder: (_, onTapChild) => _EggSplitNotification(onTapChild: onTapChild, image: image, level: level),
    onTapNotification: (ctx) => PageConfig.instance.popToHomePetEditEggRotate(ctx),
    duration: duration,
  );
}

class _EggSplitNotification extends StatelessWidget {
  final Widget onTapChild;
  final String image;
  final int level;

  _EggSplitNotification({@required this.onTapChild, @required this.image, @required this.level});

  @override
  Widget build(BuildContext context) {
    return NotificationBg(
      child: Padding(
        padding: EdgeInsets.all(convertWidth(context, 5)),
        child: Row(
          children: <Widget>[
            Image.asset(
              image,
              width: convertWidth(context, 58),
            ),
            SizedBox(width: convertWidth(context, 15)),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: convertWidth(context, 2)),
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(text: S.of(context).notification_pass),
                      TextSpan(text: ' $level ', style: TextStyle(color: HexColor('#F0504D'))),
                      TextSpan(text: S.of(context).notification_more_levels),
                    ],
                    style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold, height: 1.5),
                  ),
                ),
              ),
            ),
            SizedBox(width: convertWidth(context, 15)),
            onTapChild,
            SizedBox(width: convertWidth(context, 11)),
          ],
        ),
      ),
    );
  }
}
