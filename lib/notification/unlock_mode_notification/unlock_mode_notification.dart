import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

void showUnlockModeNotification(
    BuildContext context, {
      @required String umengKey,
      Map<String, String> umengMap,
      @required String bgImage,
      @required String text,
      Duration duration = const Duration(seconds: 5),
    }) {
  showNotification(
    context,
    umengKey: umengKey,
    umengMap: umengMap,
    onTapChildList: [],
    builder: (_, onTapChildList, timeStream) => UnlockModeNotification(
      bgImage: bgImage,
      text: text,
    ),
    onTapNotification: null,
    duration: duration,
  );
}

class UnlockModeNotification extends StatelessWidget {
  final String bgImage;
  final String modeName;
  final String text;
  final int level;

  UnlockModeNotification({
    @required this.bgImage,
    @required this.modeName,
    @required this.text,
    @required this.level,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Material(
        color: Colors.transparent,
        child: Container(
          width: 360.w,
          height: 87.w,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(bgImage)),
          ),
          padding: EdgeInsets.only(left: 100.w, right: 30.w, top: 17.w),
          child: Container(
            alignment: Alignment.center,
            child: Text(
              text,
              style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold, height: 1.5),
            )
          ),
        ),
      ),
    );
  }
}