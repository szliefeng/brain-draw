import 'dart:math';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/level_list_model.dart';
import 'package:bestBrain/pages/game_page/game_material_view_widget.dart';
import 'package:bestBrain/pages/home_page/home_level_list.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/common_top_bar.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:simple_animations/simple_animations.dart';

class LevelListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        return false;
      },
      child: Scaffold(
        backgroundColor: Color(0xffffffff),
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover),
              Align(
                  alignment: Alignment.topCenter,
                  child: CommonTopBar(
                    onBack: () {
                      MusicPlayUtil.playButtonMusic(context);
                      Navigator.of(context).pop();
                    },
                  )),
              Positioned(
                left: 0,
                right: 0,
                top: 64.0 + 20,
                bottom: 0,
                child: Column(children: [
                  Expanded(flex: 1, child: LevelListWidget()),
                  TmpAdMobBanner(),
                ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}


