import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingVibratorWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(R.assetsImagesSettingVibration, width: 44, height: 44),
        SizedBox(width: 7),
        Text(
          S.of(context).setting_vibration,
          style: TextStyle(
              fontSize: 19.5,
              color: Colors.black,
              fontWeight: getFontWeight(context),
              fontFamily: getFamilyName(context),
              decoration: null),
        ),
        Spacer(),
        Selector<GlobalModel, bool>(
            selector: (context, model) => model.isVibration,
            builder: (context, isPlay, child) => GestureDetector(
                  onTap: () {
                    umengEvent(name: "setting_vibration", label: "${!isPlay}");
                    if (!isPlay) {
                      MusicPlayUtil.onceVibration2(context);
                    }
                    Provider.of<GlobalModel>(context, listen: false).isVibration = !isPlay;
                  },
                  child: Image.asset(
                    isPlay ? R.assetsImagesSettingVibrationOn : R.assetsImagesSettingVibrationOff,
                    width: 66,
                    height: 34,
                  ),
                ))
      ],
    );
  }
}
