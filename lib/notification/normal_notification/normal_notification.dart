import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/notification/notification_bg.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';

void showNormalNotification(
  BuildContext context, {
  @required String umengKey,
  Map<String, String> umengMap,
  @required String image,
  @required String text,
  @required OnTapNotification onTap,
  Duration duration = const Duration(seconds: 5),
}) {
  var _onDismiss;

  showNotification(
    context,
    umengKey: umengKey,
    umengMap: umengMap,
    child: NormalNotification(
      onTap: (ctx) {
        onTap?.call(ctx);
        _onDismiss?.call();
      },
      image: image,
      text: text,
    ),
    callback: (onDismiss) => _onDismiss = onDismiss,
    duration: duration,
  );
}

class NormalNotification extends StatelessWidget {
  final OnTapNotification onTap;
  final String image;
  final String text;

  NormalNotification({this.onTap, this.image, this.text});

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
            InkWell(
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              onTap: (){
                onTap(context);
              },
              child: Image.asset(
                R.assetsImagesIcNotificationNext,
                width: convertWidth(context, 37),
                height: convertWidth(context, 47),
              ),
            ),
            SizedBox(width: convertWidth(context, 11)),
          ],
        ),
      ),
    );
  }
}
