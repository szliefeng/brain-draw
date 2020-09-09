import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/ball_list_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeBottomBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, int>(
      selector: (context, model) => model.currentTab,
      builder: (context, index, child) => Container(
        constraints: BoxConstraints(maxHeight: min(95, MediaQuery.of(context).size.height / 6)),
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: Container(
                alignment: Alignment.bottomCenter,
                child: FractionallySizedBox(
                  widthFactor: 1,
                  heightFactor: 0.8,
                  child: Image.asset(R.assetsImagesHomeBottomBarBg, fit: BoxFit.fill),
                ),
              ),
            ),
            Align(
              alignment: Alignment.topCenter,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: <Widget>[
                  InkWell(
                    onTap: () async {
                      MusicPlayUtil.playButtonMusic(context);
                      Provider.of<HomeModel>(context, listen: false).setCurrentTab(0);
                      Provider.of<BallListModel>(context, listen: false).initData();
                    },
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    child: Container(
                      width: index == 0 ? 88 : 72,
                      height: index == 0 ? 84 : 69,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(index == 0
                                  ? R.assetsImagesHomeBottomBarMainLineOn
                                  : R.assetsImagesHomeBottomBarMainLineOff))),
                      alignment: Alignment(0.0, index == 0 ? 0.74 : 0.80),
                      child: Text(
                        S.of(context).mainLine,
                        style: TextStyle(fontSize: 11, color: Colors.black),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      MusicPlayUtil.playButtonMusic(context);
                      Provider.of<HomeModel>(context, listen: false).setCurrentTab(1);
                    },
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    child: Container(
                      width: index == 1 ? 88 : 72,
                      height: index == 1 ? 84 : 69,
                      decoration: BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(index == 1
                                  ? R.assetsImagesHomeBottomBarBallsOn
                                  : R.assetsImagesHomeBottomBarBallsOff))),
                      alignment: Alignment(0.0, index == 1 ? 0.74 : 0.80),
                      child: Text(
                        S.of(context).ball,
                        style: TextStyle(fontSize: 11, color: Colors.black),
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      MusicPlayUtil.playButtonMusic(context);
                      Provider.of<HomeModel>(context, listen: false).setCurrentTab(2);
                    },
                    highlightColor: Colors.transparent,
                    splashColor: Colors.transparent,
                    child: Container(
                      width: index == 2 ? 88 : 72,
                      height: index == 2 ? 84 : 69,
                      decoration: BoxDecoration(
                          image: DecorationImage(image: AssetImage(R.assetsImagesHomeBottomBarDeveloping))),
                      alignment: Alignment(0.0, index == 2 ? 0.74 : 0.80),
                      child: Text(
                        S.of(context).developing,
                        style: TextStyle(fontSize: 11, color: Colors.black),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
