import 'package:bestBrain/pages/home_page/child/tab_ball_tip.dart';
import 'package:bestBrain/pages/home_page/child/tab_detective_tip.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

class TabTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(0, 20.w),
      child: IgnorePointer(
        child: Container(
          height: 70.w,
          child: Stack(
            children: <Widget>[
              Align(
                alignment: Alignment(0.4, 0),
                child: TabDetectiveTip(),
              ),
              Align(
                alignment: Alignment(0.8, 0),
                child: TabBallTip(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
