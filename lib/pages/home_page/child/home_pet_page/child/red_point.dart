import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

class RedPoint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Transform.translate(
      offset: Offset(1.5.w, -2.5.w),
      child: Image.asset(
        R.assetsImagesIcRedPoint,
        width: 15.w,
      ),
    );
  }
}
