import 'dart:async';
import 'dart:ui';

import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_help_model.dart';
import 'package:bestBrain/model/provider/game_model/game_level_title_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class GameBottomGuideWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector<GameModel, bool>(
        builder: (_, isShow, child) => Visibility(
          visible: isShow,
          child: child!,
        ),
        selector: (_, model) =>
        (model.customsPass > drawTutorialAddLevel + 1 && model.customsPass < drawTutorialAddLevel + 5) &&
            model.gameMode == normalMode &&
            model.baseGame?.gameStatus != GameStatus.correct &&
            model.hintCount == 3,
        child: Container(
          width: 292.w,
          height: 44.w,
          margin: EdgeInsets.only(bottom: 105.w + bottomAdHeight),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.centerRight,
                child: Container(
                  height: 32.w,
                  width: 272.w,
                  alignment: Alignment(-0.1, 0.0),
                  decoration: BoxDecoration(
                    color: Color(0xff28272B),
                    borderRadius: BorderRadius.only(bottomRight: Radius.circular(16.w), topRight: Radius.circular(16.w)),
                  ),
                  child: _DrawAnswer(),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: _LightBulb(),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Transform.translate(
                  offset: Offset(12.w, -39.w),
                  child: _NoviceTips(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NoviceTips extends StatefulWidget {
  @override
  __NoviceTipsState createState() => __NoviceTipsState();
}

class __NoviceTipsState extends State<_NoviceTips> with AnimationMixin, RouteAware, RouteObserverMixin {
late   Animation<double> _scale;

late   Timer _timer;

  bool _isHide = false;

  @override
  void initState() {
    super.initState();
    _scale = 1.0.tweenTo(0.0).curved(Curves.easeIn).animate(controller);
    _timer = Timer(3.seconds, () {
      controller.play(duration: 250.milliseconds);
      _isHide = true;
    });
  }

  @override
  void didPushNext() {
    super.didPushNext();
    _timer?.cancel();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    if(!_isHide) {
      _timer = Timer(3.seconds, () {
        controller.play(duration: 250.milliseconds);
        _isHide = true;
      });
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      alignment: Alignment(-0.7, 1.0),
      child: Container(
        width: 112.w,
        height: 45.w,
        alignment: Alignment(0.0, -0.3),
        decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameAnswerWhiteBg))),
        child: Text(
          S.of(context).noviceTips,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
      ),
    );
  }
}

class _LightBulb extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Image.asset(R.assetsImagesGameAnswerLightBulb, width: 43.w, height: 44.w);
  }
}

class _DrawAnswer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameDrawAnswerModel, String>(
      builder: (_, answer, child) => Text(
        '$answer',
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16.sp),
      ),
      selector: (_, model) => model.translateAnswer,
    );
  }
}

class GameNeedGuessWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Selector2<GameModel, GameHelpModel, bool>(
        builder: (_, isShow, child) => Visibility(
            visible: isShow,
            child: child!,
        ),
        selector: (_, model, gameDrawTipModel) => model.customsPass == drawTutorialAddLevel + 5 && model.baseGame?.gameStatus != GameStatus.correct && gameDrawTipModel.isShowNeedGuess,
        child: Container(
          width: 292.w,
          height: 86.w,
          margin: EdgeInsets.only(bottom: 110.w + bottomAdHeight),
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomCenter,
                child: Image.asset(R.assetsImagesGameNeedGuessLightBg, width: 292.w, height: 44.w),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: Transform.translate(
                    offset: Offset(12.w, -40.w),
                    child: _NeedGuessTip()),
              )
            ],
          ),
        ),
      ),
    );
  }
}


class _NeedGuessTip extends StatefulWidget {
  @override
  __NeedGuessTipState createState() => __NeedGuessTipState();
}

class __NeedGuessTipState extends State<_NeedGuessTip> {

  Timer? _timer;

  int time = 0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(1.seconds, (timer) {
      time ++;

      if(time >= 8) {
        _timer?.cancel();
        Provider.of<GameHelpModel>(context, listen: false).hideNeedGuess(onHide: (){
          Provider.of<GameLevelTitleModel>(context, listen: false).resetHideLevelTitle(isRefresh: true);
        });
      }
      setState(() {});
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 173.w,
      height: 86.w,
      alignment: Alignment.center,
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameNeedGuessTip))),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Text(
              S.of(context).nowYouNeedToGuessWhatToDraw,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          SizedBox(height: 4.w),
          InkWell(
            splashColor: Colors.transparent,
            highlightColor: Colors.transparent,
            onTap: () {
              Provider.of<GameHelpModel>(context, listen: false).hideNeedGuess(onHide: () {
                Provider.of<GameLevelTitleModel>(context, listen: false).resetHideLevelTitle(isRefresh: true);
              });
            },
            child: Container(
              width: 77.w,
              height: 27.w,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameNeedGuessOkBg))),
              alignment: Alignment.center,
              child: Text(
                '${S.of(context).OK}(${8 - time}s)',
                style: TextStyle(
                  fontSize: 15.sp,
                  color: Colors.black,
                  fontWeight: FontWeight.bold
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
