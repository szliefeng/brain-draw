import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/setting_dialog_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingLanguageWidget extends StatefulWidget {
  @override
  _SettingLanguageWidgetState createState() => _SettingLanguageWidgetState();
}

class _SettingLanguageWidgetState extends State<SettingLanguageWidget> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Image.asset(R.assetsImagesSettingLanguagePic, width: 44.w, height: 44.w),
        SizedBox(width: 7.w),
        Expanded(
          flex: 1,
          child: Text(
            S.of(context).setting_language,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontSize: 19.5.sp,
                color: Colors.black,
                fontWeight: getFontWeight(context),
                fontFamily: getFamilyName(context)),
          ),
        ),
        GestureDetector(
          onTap: () {
            FeedbackUtil.click();
            Provider.of<SettingDialogModel>(context, listen: false).changeShowStatus();
          },
          child: Container(
            height: 34.w,
            padding: EdgeInsets.symmetric(horizontal: 10.w),
            alignment: Alignment(-0.8, 0.0),
            decoration: BoxDecoration(
                color: Color(0xff95CE5A),
                borderRadius: BorderRadius.all(Radius.circular(16.w)),
                border: Border.all(color: Colors.black, width: 2.0.w)),
            child: Selector<SettingDialogModel, String>(
              selector: (context, model) => model.currentLanguageName,
              builder: (context, languageName, child) => Text(
                languageName,
                style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: Colors.black),
              ),
            ),
          ),
        )
      ],
    );
  }
}
