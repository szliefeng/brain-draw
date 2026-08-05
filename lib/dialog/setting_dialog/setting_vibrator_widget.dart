import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingVibratorWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(R.assetsImagesSettingVibration, width: 44.w, height: 44.w),
        SizedBox(width: 7.w),
        Text(
          S.of(context).setting_vibration,
          style: TextStyle(fontSize: 19.5.w, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context), decoration: null),
        ),
        Spacer(),
        Selector<SettingsToolModel, bool>(
          selector: (context, model) => model.vibrate,
          builder: (context, isPlay, child) => GestureDetector(
            onTap: () => Provider.of<SettingsToolModel>(context, listen: false).logic.onVibrate(),
            child: Image.asset(
              isPlay ? R.assetsImagesSettingVibrationOn : R.assetsImagesSettingVibrationOff,
              width: 66.w,
              height: 34.w,
            ),
          ),
        ),
      ],
    );
  }
}
