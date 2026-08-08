import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/notification/base_notification.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:bestBrain/utils/hex_color.dart';

void showUnlockRemindNotification(
  BuildContext context, {
  required String umengKey,
  Map<String, String>? umengMap,
  required String bgImage,
  required String modeName,
  required String name,
  int level = 5,
  Duration duration = const Duration(seconds: 5),
}) {
  showNotification(
    context,
    umengKey: umengKey,
    umengMap: umengMap ?? {},
    onTapChildList: [],
    builder: (_, onTapChildList, timeStream) => UnlockRemindNotification(
      bgImage: bgImage,
      modeName: modeName,
      name: name,
      level: level,
    ),
    onTapNotification: null,
    duration: duration,
  );
}

class UnlockRemindNotification extends StatelessWidget {
  final String bgImage;
  final String modeName;
  final String name;
  final int level;

  UnlockRemindNotification({
    required this.bgImage,
    required this.modeName,
    required this.name,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 360.w,
        height: 87.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(bgImage)),
        ),
        padding: EdgeInsets.only(left: 100.w, right: 30.w, top: 17.w),
        child: Container(
          alignment: Alignment.center,
          child: RichText(
            text: level != null ? TextSpan(
              children: [
                TextSpan(text: modeName),
                TextSpan(text: ': '),
                TextSpan(text: name),
                TextSpan(text: ', '),
                TextSpan(text: S.of(context).there_are),
                TextSpan(text: S.of(context).number_levels(level), style: TextStyle(color: HexColor('#F0504D'))),
                TextSpan(text: S.of(context).to_unlock),
              ],
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold, height: 1.5),
            ) : TextSpan(
              children: [
                TextSpan(text: modeName),
                TextSpan(text: ': '),
                TextSpan(text: name),
              ],
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold, height: 1.5),
            ),
          ),
        ),
      ),
    );
  }
}
