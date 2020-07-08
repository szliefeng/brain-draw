import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';
import 'package:launch_review/launch_review.dart';

class SettingRatingWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        umengEvent(name: "setting_rating");
        MusicPlayUtil.playButtonMusic(context);
        LaunchReview.launch(androidAppId: "com.game.brain.draw", iOSAppId: "1519040487");
      },
      child: Row(
        children: [
          Image.asset(R.assetsImagesSettingRating, width: 44, height: 44),
          SizedBox(width: 7),
          Text(
            S.of(context).setting_rating,
            style: TextStyle(fontSize: 19.5, color: Colors.black, fontFamily: "baloob"),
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
