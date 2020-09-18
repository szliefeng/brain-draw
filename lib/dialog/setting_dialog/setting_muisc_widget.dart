import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingMusicWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(R.assetsImagesSettingMusic, width: 44, height: 44),
        SizedBox(width: 7),
        Text(
          S.of(context).setting_music,
          style: TextStyle(
              fontSize: 19.5,
              color: Colors.black,
              fontWeight: getFontWeight(context),
              fontFamily: getFamilyName(context),
              decoration: null),
        ),
        Spacer(),
        Selector<GlobalModel, bool>(
            selector: (context, model) => model.isPlayMusic,
            builder: (context, isPlay, child) => GestureDetector(
                  onTap: () {
                    umengEvent(name: "setting_play_music", label: "${!isPlay}");
                    Provider.of<GlobalModel>(context, listen: false).isPlayMusic = !isPlay;
                    if (!isPlay) {
                      MusicPlayUtil.playButtonMusic2(context);
                      MusicPlayUtil.onResumeBackgroundMusic(context);
                    } else {
                      //关闭音乐打点
                      AdjustHelper.adjustTrackEvent(AdjustHelper.close_music);
                      MusicPlayUtil.audioPlayer?.pause();
                    }
                  },
                  child: Image.asset(
                    isPlay ? R.assetsImagesSettingMusiceOn : R.assetsImagesSettingMusicOff,
                    width: 66,
                    height: 34,
                  ),
                ))
      ],
    );
  }
}
