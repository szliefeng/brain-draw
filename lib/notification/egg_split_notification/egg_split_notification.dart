import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/notification/notification_bg.dart';
import 'package:bestBrain/notification/notification_next.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:flutter_screenutil/size_extension.dart';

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
    onTapChildList: [NotificationNext()],
    builder: (_, onTapChildList, timeStream) => _EggSplitNotification(onTapChildList: onTapChildList, image: image, level: level),
    onTapNotification: (ctx, index) => PageConfig.instance.popToHomePetEditEggRotate(ctx),
    duration: duration,
  );
}

class _EggSplitNotification extends StatelessWidget {
  final List<Widget> onTapChildList;
  final String image;
  final int level;

  _EggSplitNotification({@required this.onTapChildList, @required this.image, @required this.level});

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
            SizedBox(width: 15.w),
            onTapChildList[0],
            SizedBox(width: 11.w),
          ],
        ),
      ),
    );
  }
}
