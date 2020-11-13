import 'dart:io';

import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/game_page/game_level_title_widget.dart';
import 'package:bestBrain/pages/game_page/game_timing_time_widget.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/game_coin_num_widget.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class GameTopBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return SafeArea(
      child: Container(
        height: 66.w,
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
                      child: _GameTopBarSetting(),
                    ),
                  SizedBox(
                    width: 16.w,
                  ),
                  Expanded(child: model.gameMode == storyMode ? _GameTopBarProgress() : Container()),
                  if (isShowCartoon)
                    Align(
                      alignment: Alignment(0.0, -0.28),
                      child: _GameTopBarSetting(),
                    ),
                  if (!isShowCartoon)
                    Align(
                      alignment: Alignment(0.0, -0.35),
                      child: Transform.translate(offset: Offset(7.0, 0.0), child: GameTimingTime(true)),
                    ),
                  SizedBox(width: 16.w),
                  Align(alignment: Alignment(0.0, -0.55), child: GameCoinNumWidget(isClick: true)),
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
        style: TextStyle(fontSize: 22.sp, color: Color(0xff2b2b2b), fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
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
    } else if (customsPass == 3) {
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
          double value = model.storyLevelModel.calculateProgressLength(constraints.maxWidth - 6.w);
          return Container(
            child: Stack(
              children: [
                Align(
                  alignment: Alignment(-1.0, 0.1),
                  child: Container(
                    margin: EdgeInsets.only(right: 6.w),
                    height: 13.w,
                    decoration: BoxDecoration(
                      color: Color(0xff9B7700),
                      borderRadius: BorderRadius.all(Radius.circular(12.w)),
                      border: Border.all(),
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment(-1.0, 0.1),
                  child: AnimatedContainer(
                    height: 13.w,
                    width: value,
                    margin: EdgeInsets.only(right: 6.w),
                    duration: Duration(milliseconds: 1500),
                    decoration: BoxDecoration(
                      color: Color(0xffFFCB20),
                      borderRadius: BorderRadius.all(Radius.circular(12.w)),
                      border: Border.all(),
                    ),
                  ),
                ),
                AnimatedPositioned(
                  left: value - 18.w < 0 ? 0 : value - 18.w,
                  top: 6.w,
                  duration: Duration(milliseconds: 1500),
                  child: Image.asset(
                    _getProgressImage(model.customsPass),
                    width: 24.w,
                    height: 40.w,
                  ),
                ),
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
    return SizedBox(width: 76.w, height: 60.w);
  }
}

class _GameTopBarSetting extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return InkWell(
      splashColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        var bgBlur = true;

        if (Platform.isIOS) bgBlur = model.gameMode != ballsMode;

        showGameSettingDialog(context, level: model.gameMode == normalMode ? model.customsPass : null, exitGameCall: () {
          model.onTopBack();
        }, bgBlur: bgBlur);
      },
      child: Padding(
        padding: EdgeInsets.only(left: 16.w),
        child: Image.asset(
          R.assetsImagesGameTopBarSetting,
          width: 42.w,
          height: 42.w,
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
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (isClick) {
          umengEvent(name: "game_click_store");
          FeedbackUtil.click();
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
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameLightNumBg))),
                  child: Selector<PlayerModel, int>(
                    builder: (_, light, child) => Text(
                      "$light",
                      textAlign: TextAlign.center,
                      softWrap: true,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    selector: (_, model) => model.light,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}