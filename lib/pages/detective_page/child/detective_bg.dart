import 'package:bestBrain/r.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:bestBrain/widgets/tmp_safe_bottom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:native_color/native_color.dart';
import 'package:flutter_screenutil/size_extension.dart';

class DetectiveBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: <Widget>[
        Column(
          children: <Widget>[
            Expanded(
              child: Container(color: HexColor('#EDEDED')),
            ),
            Expanded(
              child: Container(color: HexColor('#929FBF')),
            ),
          ],
        ),
        Column(
          children: <Widget>[
            Expanded(
              child: Center(
                child: Transform.translate(
                  offset: Offset(0, -22.w),
                  child: Image.asset(
                    R.assetsImagesSceneChoosePeople,
                    fit: BoxFit.fill,
                    height: 553.5.w,
                    width: double.infinity,
                  ),
                ),
              ),
            ),
            TmpAdMobBanner(alwaysShow: true),
            TmpSafeBottom(),
          ],
        ),
      ],
    );
  }
}
