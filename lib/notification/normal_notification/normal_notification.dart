import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/notification/notification_bg.dart';
import 'package:bestBrain/notification/notification_next.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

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
        padding: EdgeInsets.all(5.w),
        child: Row(
          children: <Widget>[
            Image.asset(
              image,
              width: 58.w,
            ),
            SizedBox(width: 15.w),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: 2.w),
                child: text == null
                    ? Container()
                    : Text(
                        text,
                        style: TextStyle(color: Colors.black, fontSize: 14, fontWeight: FontWeight.bold, height: 1.5),
                      ),
              ),
            ),
            SizedBox(width: 15.w),
            onTapChild,
            SizedBox(width: 11.w),
          ],
        ),
      ),
    );
  }
}
