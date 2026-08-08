import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/notification/base_notification.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

void showUnlockModeNotification(
    BuildContext context, {
      required String umengKey,
      Map<String, String>? umengMap,
      required String bgImage,
      required String modeName,
      required String name,
      required OnTapNotification onTapNotification,
      Duration duration = const Duration(seconds: 5),
    }) {
  showNotification(
    context,
    umengKey: umengKey,
    umengMap: umengMap ?? const {},
    onTapChildList: [_Yes(), _No()],
    builder: (_, onTapChildList, timeStream) => UnlockModeNotification(
      tapChildList: onTapChildList,
      bgImage: bgImage,
      modeName: modeName,
      name: name,
      timeStream: timeStream,
    ),
    onTapNotification: onTapNotification,
    duration: duration,
  );
}

class UnlockModeNotification extends StatelessWidget {
  final List<Widget> tapChildList;
  final String bgImage;
  final String modeName;
  final String name;
  final Stream<int> timeStream;

  UnlockModeNotification({
    required this.tapChildList,
    required this.bgImage,
    required this.modeName,
    required this.name,
    required this.timeStream,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Material(
        type: MaterialType.transparency,
        child: Container(
          width: 360.w,
          height: 119.w,
          decoration: BoxDecoration(
            image: DecorationImage(image: AssetImage(bgImage)),
          ),
          padding: EdgeInsets.only(left: 120.w, right: 30.w, top: 17.w, bottom: 13.5),
          child: Column(
            children: <Widget>[
              Expanded(
                child: Container(
                  alignment: Alignment.center,
                  child: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(text: modeName),
                        TextSpan(text: ': '),
                        TextSpan(text: name),
                        TextSpan(text: ' '),
                        TextSpan(text: S.of(context).is_unlocked_you_want_to_play_it),
                      ],
                      style: TextStyle(color: Colors.black, fontSize: 14.sp, fontWeight: FontWeight.bold, height: 1.5),
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: <Widget>[
                  _CountDownTimer(timeStream),
                  SizedBox(width: 10.w),
                  tapChildList[0],
                  SizedBox(width: 6.w),
                  tapChildList[1],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Yes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 77.w,
      height: 32.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcNotificationYes)),
      ),
      alignment: Alignment.center,
      child: StrokeTextWidget(
        text: S.of(context).yes,
        fontSize: 14.sp,
      ),
    );
  }
}

class _No extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 77.w,
      height: 32.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcNotificationNo)),
      ),
      alignment: Alignment.center,
      child: StrokeTextWidget(
        text: S.of(context).no,
        fontSize: 14.sp,
      ),
    );
  }
}

class _CountDownTimer extends StatelessWidget {
  final Stream<int> timeStream;

  _CountDownTimer(this.timeStream);

  @override
  Widget build(BuildContext context) {
    return StreamBuilder(
      stream: timeStream,
      builder: (_, snapshot) => Container(
        width: 37.w,
        height: 37.w,
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesUnlockModeNotificationCountdown))),
        alignment: Alignment.center,
        child: Text(
          '${snapshot.data}s',
          style: TextStyle(
            fontSize: 14.5.sp,
            color: Colors.black,
            fontFamily: 'baloob',
          ),
        ),
      ),
    );
  }
}
