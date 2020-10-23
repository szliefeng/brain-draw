import 'dart:io';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_level_title_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameTopBarWidget extends StatelessWidget {
  final String isBackHome;

  GameTopBarWidget(this.isBackHome);

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return SafeArea(
      child: Container(
        height: 66,
        child: Stack(
          children: [
            Selector<GlobalModel, bool>(
              selector: (context, model) => model.isShowCartoon,
              builder: (context, isShowCartoon, child) => Row(
                children: [
                  if (isShowCartoon) _GameTopBarEmpty(),
                  if (!isShowCartoon)
                    Align(
                      alignment: Alignment(0.0, -0.28),
                      child: _GameTopBarSetting(
                        isBackHome: isBackHome,
                      ),
                    ),
                  SizedBox(
                    width: 16,
                  ),
                  Expanded(child: model.gameMode == storyMode ? _GameTopBarProgress() : Container()),
                  if (isShowCartoon)
                    Align(
                      alignment: Alignment(0.0, -0.28),
                      child: _GameTopBarSetting(
                        isBackHome: isBackHome,
                      ),
                    ),
                  if (!isShowCartoon)
                    Align(
                      alignment: Alignment(0.0, -0.10),
                      child: AreaIcon(),
                    ),
                  SizedBox(width: 16),
                  Align(alignment: Alignment(0.0, -0.55), child: StoreNumWidget(isClick: true)),
                ],
              ),
            ),
            if (model.gameMode != storyMode)
              Align(
                alignment: Alignment(0.0, -0.1),
                child: GameLevelTitle(),
              ),
          ],
        ),
      ),
    );
  }
}

class GameLevelTitle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, int>(
      selector: (context, model) => model.customsPass,
      builder: (context, customsPass, child) => Text(
        S.of(context).game_level(customsPass + 1),
        style: TextStyle(
            fontSize: 23,
            color: Color(0xff2b2b2b),
            fontWeight: getFontWeight(context),
            fontFamily: getFamilyName(context)),
      ),
    );
  }
}

class _GameTopBarProgress extends StatefulWidget {
  @override
  __GameTopBarProgressState createState() => __GameTopBarProgressState();
}

class __GameTopBarProgressState extends State<_GameTopBarProgress> {
  _getProgressImage(int customsPass) {
    if (customsPass == 0) {
      return R.assetsImagesGameTopBarPrincessProgress;
    } else if (customsPass == 1) {
      return R.assetsImagesGameTopBarLifeProgress;
    } else if (customsPass == 2) {
      return R.assetsImagesGameTopBarSisterProgress;
    }else if(customsPass == 3){
      return R.assetsImagesGameTopBarCastleProgress;
    }
    return R.assetsImagesGameTopBarPrincessProgress;
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);

    return Selector<GameModel, int>(
      selector: (context, model) => model.storyLevelModel.storySchedule,
      builder: (context, schedule, child) => LayoutBuilder(
        builder: (context, constraints) {
          double value = model.storyLevelModel.calculateProgressLength(constraints.maxWidth - 6);
          return Container(
            child: Stack(
              children: [
                Align(
                  alignment: Alignment(-1.0, 0.1),
                  child: Container(
                    margin: EdgeInsets.only(right: 6),
                    height: 13,
                    decoration: BoxDecoration(
                      color: Color(0xff9B7700),
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      border: Border.all(),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment(-1.0, 0.1),
                  child: AnimatedContainer(
                    height: 13,
                    width: value,
                    margin: EdgeInsets.only(right: 6),
                    duration: Duration(milliseconds: 1500),
                    decoration: BoxDecoration(
                      color: Color(0xffFFCB20),
                      borderRadius: BorderRadius.all(Radius.circular(12)),
                      border: Border.all(),
                    ),
                  ),
                ),
                AnimatedPositioned(
                    left: value - 18 < 0 ? 0 : value - 18,
                    top: 6,
                    duration: Duration(milliseconds: 1500),
                    child: Image.asset(_getProgressImage(model.customsPass), width: 24, height: 40)),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _GameTopBarEmpty extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(width: 76, height: 60);
  }
}

class GameTopBarCartoon extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, bool>(
      selector: (context, model) => model.isShowCartoon,
      builder: (context, isShowCartoon, child) => Visibility(
        visible: isShowCartoon,
        child: Image.asset(
          R.assetsImagesGameTopBarCartoon,
          width: 108,
          height: 92,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

class _GameTopBarSetting extends StatelessWidget {
  final String isBackHome;

  const _GameTopBarSetting({this.isBackHome});

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        var bgBlur = true;

        if(Platform.isIOS) bgBlur = model.gameMode != ballsMode;

        showGameSettingDialog(context,isBackHome: isBackHome,level: model.gameMode == normalMode ? model.customsPass : null, exitGameCall: () {
          model.onTopBack();
        }, bgBlur: bgBlur);
      },
      child: Padding(
        padding: EdgeInsets.only(left: 16),
        child: Image.asset(
          R.assetsImagesGameTopBarSetting,
          width: 42,
          height: 42,
        ),
      ),
    );
  }
}

class StoreNumWidget extends StatelessWidget {
  final bool isClick;

  StoreNumWidget({this.isClick = false});

  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, int>(
        selector: (context, model) => model.tipCount,
        builder: (context, count, child) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (isClick) {
                  umengEvent(name: "game_click_store");
                  MusicPlayUtil.playButtonMusic(context);
                  if (Provider.of<GameModel>(context, listen: false).normalLevelModel.isShowTutorial) {
                    return;
                  }
                  Provider.of<GlobalModel>(context, listen: false).isGameToStore = true;
                  PageConfig.instance.startStorePage(context);
                }
              },
              child: Padding(
                padding: EdgeInsets.only(right: 14),
                child: Container(
                  width: 45,
                  height: 44,
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.bottomLeft,
                        child: Image.asset(R.assetsImagesGameLightNumPic, width: 34, height: 37),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: Container(
                          width: 29,
                          height: 15,
                          alignment: Alignment.center,
                          decoration:
                              BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameLightNumBg))),
                          child: Text(
                            "$count",
                            textAlign: TextAlign.center,
                            softWrap: true,
                            style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ));
  }
}
