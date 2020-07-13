import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/email_util.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';

class SettingFeedBackWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        umengEvent(name: "setting_feedback");
        MusicPlayUtil.playButtonMusic(context);
        sendEmail(context);
      },
      child: Row(
        children: [
          Image.asset(R.assetsImagesSettingFeedback, width: 44, height: 44),
          SizedBox(width: 7),
          Text(
            S.of(context).setting_feedback,
            style: TextStyle(
                fontSize: 19.5,
                color: Colors.black,
                fontWeight: getFontWeight(context),
                fontFamily: getFamilyName(context)),
          ),
          Spacer(),
          Image.asset(
            R.assetsImagesSettingRightArrow,
            width: 30,
            height: 30,
          )
        ],
      ),
    );
  }
}
