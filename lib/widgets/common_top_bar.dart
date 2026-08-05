import 'package:bestBrain/pages/home_page/child/home_pet_page/child/home_pet_top.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoreTopBar extends StatelessWidget {
  final VoidCallback? onBack;
  final bool showBack;

  StoreTopBar({this.onBack, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 49.w,
      padding: EdgeInsets.only(top: 6.w),
      child: Row(
        children: [
          SizedBox(width: 10.5.w),
          if (showBack)
            InkWell(
              onTap: onBack,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Image.asset(R.assetsImagesStoreBack, width: 43.w),
            ),
          Expanded(child: Container()),
          LightNormal(),
          SizedBox(width: 13),
          CoinNormal(),
          SizedBox(width: 12.5.w),
        ],
      ),
    );
  }
}

class CommonTopBar extends StatelessWidget {
  final VoidCallback? onBack;
  final bool enable;
  final bool showBack;

  CommonTopBar({this.onBack, this.enable = true, this.showBack = true});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 49.w,
      padding: EdgeInsets.only(top: 6.w),
      child: Row(
        children: [
          SizedBox(width: 10.5.w),
          if (showBack)
            InkWell(
              onTap: onBack,
              splashColor: Colors.transparent,
              highlightColor: Colors.transparent,
              child: Image.asset(R.assetsImagesStoreBack, width: 43.w),
            ),
          Expanded(child: Container()),
          Light(enable: enable),
          SizedBox(width: 7.5),
          Coin(enable: enable),
          SizedBox(width: 9.5.w),
        ],
      ),
    );
  }
}
