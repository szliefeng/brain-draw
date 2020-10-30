import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/notification/notification_bg.dart';
import 'package:bestBrain/notification/notification_next.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';

void showNormalNotification(
  BuildContext context, {
  @required String umengKey,
  Map<String, String> umengMap,
  @required String image,
  @required String text,
  @required OnTapNotification onTapNotification,
  Duration duration = const Duration(seconds: 5),
}) {
  showNotification(
    context,
    umengKey: umengKey,
    umengMap: umengMap,
    onTapChild: NotificationNext(),
    builder: (_, onTapChild) => NormalNotification(onTapChild: onTapChild, image: image, text: text),
    onTapNotification: onTapNotification,
    duration: duration,
  );
}

class NormalNotification extends StatelessWidget {
  final Widget onTapChild;
  final String image;
  final String text;

  NormalNotification({@required this.onTapChild, @required this.image, @required this.text});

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
                child: text == null
                    ? Container()
                    : Text(
                        text,
                        style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold, height: 1.5),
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
