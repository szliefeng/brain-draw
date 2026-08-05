import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:bestBrain/utils/hex_color.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTutorialStep2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(-190.w, -120.w),
      child: Container(
        width: 190.w,
        height: 65.w,
        decoration: BoxDecoration(
          image: DecorationImage(image: AssetImage(R.assetsImagesIcHomeTutorialTextRightBg)),
        ),
        alignment: Alignment(0, -0.2),
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Text(
          S.of(context).home_tutorial_step2,
          style: TextStyle(color: HexColor('#28272B'), fontSize: 14, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
