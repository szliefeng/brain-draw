import 'package:bestBrain/pages/home_page/child/tab_detective_tip.dart';
import 'package:bestBrain/pages/home_page/child/tab_story_tip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TabTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        height: 70.w,
        child: Stack(
          children: <Widget>[
            Align(
              alignment: Alignment(0.4, 0),
              child: TabStoryTip(),
            ),
            Align(
              alignment: Alignment(0.9, 0),
              child: TabDetectiveTip(),
            ),
          ],
        ),
      ),
    );
  }
}
