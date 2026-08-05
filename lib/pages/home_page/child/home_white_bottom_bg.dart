import 'dart:ui';

import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeWhiteBottomBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Image.asset(
          R.assetsImagesHomeBottomBarBg,
          width: double.infinity,
          height: 72.w,
          fit: BoxFit.fill,
        ),
        TmpAdMobBanner(),
        Container(
          height: MediaQueryData.fromWindow(window).padding.bottom,
          color: Colors.white,
        ),
      ],
    );
  }
}
