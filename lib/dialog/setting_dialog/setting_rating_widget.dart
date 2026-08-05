import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingRatingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () async {
        umengEvent(name: "setting_rating");
        FeedbackUtil.click();
        final InAppReview inAppReview = InAppReview.instance;
        if (await inAppReview.isAvailable()) {
          await inAppReview.openStoreListing(appStoreId: "1519040487");
        }
        if (!await AdjustHelper.onlyOnceSp(AdjustHelper.rating_statistical)) {
          AdjustHelper.adjustTrackEvent(AdjustHelper.rating_statistical);
          AdjustHelper.setOnlyOnceSp(AdjustHelper.rating_statistical);
        }
      },
      child: Row(
        children: [
          Image.asset(R.assetsImagesSettingRating, width: 44.w, height: 44.w),
          SizedBox(width: 7.w),
          Text(
            S.of(context).setting_rating,
            style: TextStyle(
                fontSize: 19.5.sp,
                color: Colors.black,
                fontWeight: getFontWeight(context),
                fontFamily: getFamilyName(context)),
          ),
          Spacer(),
          Image.asset(
            R.assetsImagesSettingRightArrow,
            width: 30.w,
            height: 30.w,
          )
        ],
      ),
    );
  }
}
