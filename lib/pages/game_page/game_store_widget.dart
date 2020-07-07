import 'package:bestBrain/dialog/store_dialog.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';

class GameStoreWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 54),
      child: ClickScaleWidget(
          onTap: () {
            umengEvent(name: "game_click_store");
            MusicPlayUtil.playButtonMusic(context);
            showStoreDialog(context);
          },
          scale: 0.9,
          width: 44,
          height: 44,
          child: Image.asset(R.assetsImagesHomeStore, width: 44, height: 44)),
    );
  }
}
