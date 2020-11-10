import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

class BallTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172.w,
      height: 87.5.w,
      decoration: BoxDecoration(
        image: DecorationImage(image: AssetImage(R.assetsImagesIcHomeBallTitle)),
      ),
      alignment: Alignment(0, 0.8),
      child: FractionallySizedBox(
        heightFactor: 0.5,
        child: Center(
          child: Text(
            S.of(context).ball,
            style: TextStyle(fontSize: 25.sp),
          ),
        ),
      ),
    );
  }
}
