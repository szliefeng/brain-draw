import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/email_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingFeedBackWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        umengEvent(name: "setting_feedback");
        FeedbackUtil.click();
        sendEmail(context);
      },
      child: Row(
        children: [
          Image.asset(R.assetsImagesSettingFeedback, width: 44.w, height: 44.w),
          SizedBox(width: 7.w),
          Expanded(
            flex: 1,
            child: Text(
              S.of(context).setting_feedback,
              overflow: TextOverflow.visible,
              maxLines: 1,
              style: TextStyle(
                  fontSize: 19.5.sp,
                  color: Colors.black,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context)),
            ),
          ),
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
