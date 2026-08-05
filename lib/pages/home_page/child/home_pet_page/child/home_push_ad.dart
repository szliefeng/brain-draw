import 'package:bestBrain/widgets/home_ad.dart';
import 'package:flutter/material.dart';

import 'home_pet_change_anim.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePushAd extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return HomePetSlideAnim(
      tween: Tween<Offset>(begin: Offset.zero, end: Offset(1, 0)),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(right: 14.w),
          child: HomeAd(),
        ),
      ),
    );
  }
}
