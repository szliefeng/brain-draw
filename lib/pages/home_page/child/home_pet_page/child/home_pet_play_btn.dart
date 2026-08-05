import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomePetPlayBtn extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              umengEvent(name: 'home_pet_play_btn');
              FeedbackUtil.click();
              PageConfig.instance.startNormalGamePage(context);
            },
            child: Container(
              width: 236.w,
              height: 62.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesIcPetPlayGameBg))),
              child: StrokeTextWidget(
                text: S.of(context).goPlay,
                fontSize: 28.sp,
                fontWeight: FontWeight.w900,
                strokeWidth: 3.w,
                fontFamily: '',
              ),
            ),
          ),
          SizedBox(height: 107.w),
          TmpAdMobBanner(),
        ],
      ),
    );
  }
}
