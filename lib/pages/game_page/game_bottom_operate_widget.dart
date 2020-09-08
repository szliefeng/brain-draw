import 'dart:math';

import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_tip_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/level_show_dialog_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:bestBrain/widgets/rebound_scale_anim.dart';
import 'package:bestBrain/widgets/rebound_translate_anim.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_animations/simple_animations.dart';
import 'package:tuple/tuple.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        constraints: BoxConstraints(maxHeight: min(100, (MediaQuery.of(context).size.height / 7))),
        child: Selector2<GameModel, GameDrawTipModel, Tuple2<GameStatus, int>>(
          selector: (context, model, model2) => Tuple2(model.gameStatus, model2.drawStrokeNum),
          builder: (context, tuple, child) => tuple.item1 == GameStatus.correct
              ? _NextLevelWidget()
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _ClearWidget(),
                    Selector<GameModel, String>(
                        selector: (context, model) => model.lightAnimationName,
                        builder: (context, gameStatus, child) => _HintWidget()),
                  ],
                ),
        ),
      ),
    );
  }
}

class _NextLevelWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            flex: 46,
            child: ReboundScaleAnim(
              beginDuration: const Duration(milliseconds: 1000),
              scaleDuration: const Duration(milliseconds: 800),
              child: Container(
                height: 46,
                width: 200,
                alignment: Alignment.center,
                child: Text(
                  S.of(context).bingo,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w900,
                    color: Colors.black,
                  ),
                ),
              ),
            ),
          ),
          Expanded(
            flex: 74,
            child: ReboundTranslationAnim(
              beginDuration: const Duration(milliseconds: 1000),
              beginOffset: const Offset(0, 50),
              offsetDuration: const Duration(milliseconds: 800),
              opacityDuration: const Duration(milliseconds: 600),
              period: 1.2,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Visibility(
                    visible: Provider.of<GameModel>(context,listen: false).gameMode != ballsMode,
                    child: InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () {
                        Provider.of<GameModel>(context, listen: false).onShare(context);
                      },
                      child: Padding(padding: EdgeInsets.all(4), child: Image.asset(R.assetsImagesGameShare)),
                    ),
                  ),
                  SizedBox(width: 11),
                  InkWell(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      onTap: () async {
                        MusicPlayUtil.playButtonMusic(context);
                        await showInterstitialFuture(context);
                        Provider.of<GameModel>(context, listen: false).nextLevel();
                      },
                      child: Image.asset(R.assetsImagesNextLevel)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ClearWidget extends StatefulWidget {
  @override
  _ClearWidgetState createState() => _ClearWidgetState();
}

class _ClearWidgetState extends State<_ClearWidget> {
  FlareControls _controls;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<GameModel>(context, listen: false).onBottomClear(context, _controls);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            flex: 1,
            child: AspectRatio(
              aspectRatio: 1,
              child: FlareView(
                "assets/animations/xiangpica.flr",
                controls: _controls,
              ),
            ),
          ),
          DelayShowBox(
            child: Text(
              S.of(context).game_clear,
              style: TextStyle(
                  fontSize: 16,
                  color: Colors.black,
                  fontWeight: getFontWeight(context),
                  fontFamily: getFamilyName(context)),
            ),
            time: Duration(milliseconds: 100),
            delay: Duration(milliseconds: 50),
          )
        ],
      ),
    );
  }
}

enum HintTween { offset }

class _HintWidget extends StatefulWidget {
  @override
  _HintWidgetState createState() => _HintWidgetState();
}

class _HintWidgetState extends State<_HintWidget> {
  FlareControls _controls;

  final _tween = MultiTween<HintTween>();

  CustomAnimationControl control = CustomAnimationControl.STOP;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();

    var left = Offset(-5, 0);
    var right = Offset(5, 0);
    var offsetDuration = const Duration(milliseconds: 20);

    _tween.add(HintTween.offset, Tween(begin: Offset.zero, end: left), offsetDuration);
    for (int i = 0; i < 6; i++) {
      _tween.add(HintTween.offset, Tween(begin: left, end: right), offsetDuration);
      _tween.add(HintTween.offset, Tween(begin: right, end: left), offsetDuration);
    }
    _tween.add(HintTween.offset, Tween(begin: left, end: right), offsetDuration);
    _tween.add(HintTween.offset, Tween(begin: right, end: Offset.zero), offsetDuration);
    _tween.add(HintTween.offset, Tween(begin: Offset.zero, end: Offset.zero), Duration(milliseconds: 1000));
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    var tipModel = Provider.of<GameDrawTipModel>(context, listen: false);
    //表示当前状态为错误状态，且关卡不等于第一关，且不为跳过按钮时，且当前画笔次数大于规定的画笔次数，此时可以摇动提示用户错误。
    if (model.gameStatus == GameStatus.error &&
        (model.customsPass != 0 || (model.customsPass == 0 && model.gameMode == storyMode)) &&
        model.hintCount != 1 &&
        (tipModel.drawStrokeNum >= fewStrokesBeganToWobble || tipModel.isNoOperation)) {
      control = CustomAnimationControl.LOOP;
    } else {
      control = CustomAnimationControl.STOP;
    }
    return GestureDetector(
      onTap: () async {
        MusicPlayUtil.playButtonMusic(context);
        await model.usingTips(context);
      },
      child: Selector<GameModel, Tuple2<int, int>>(
        selector: (context, model) => Tuple2(model.customsPass, model.gameMode),
        builder: (context, tuple2, child) => Opacity(
          opacity: tuple2.item1 == 0 && tuple2.item2 == normalMode ? 0.5 : 1.0,
          child: Stack(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Expanded(
                    flex: 1,
                    child: AspectRatio(
                      aspectRatio: 1,
                      child: CustomAnimation<MultiTweenValues<HintTween>>(
                        control: control,
                        duration: _tween.duration,
                        tween: _tween,
                        builder: (context, child, value) => Transform.translate(
                          offset: value.get(HintTween.offset),
                          child: child,
                        ),
                        child: Stack(
                          children: [
                            //控制提示框的范围
                            Positioned(
                              key: LevelShowDialogHelper.hintKey,
                              top: 30,
                              bottom: 0,
                              left: 10,
                              right: 10,
                              child: Container(),
                            ),
                            FlareActor(
                              "assets/animations/light_bulb.flr",
                              fit: BoxFit.contain,
                              controller: _controls,
                              animation: model.lightAnimationName,
                              antialias: false,
                            ),
                            Positioned.fill(
                              child: Container(
                                alignment: Alignment(0.65, -0.5),
                                child: FractionallySizedBox(
                                  widthFactor: 0.35,
                                  heightFactor: 0.35,
                                  child: Selector2<GlobalModel, GameModel, bool>(
                                    selector: (context, model1, model2) =>
                                        model1.tipCount == 0 &&
                                        (model2.customsPass != 0 ||
                                            (model2.customsPass == 0 && model2.gameMode != normalMode)) &&
                                        model2.hintCount != 1 &&
                                        !model2.normalLevelModel.isShowTutorial,
                                    builder: (context, isShow, child) => AnimatedOpacity(
                                        opacity: isShow ? 1.0 : 0.0,
                                        duration: Duration(milliseconds: 300),
                                        child: Image.asset(R.assetsImagesGameAddHint)),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  DelayShowBox(
                    child: Text(
                      model.lightAnimationName == "Switch" ? S.of(context).skip : S.of(context).game_hint,
                      style: TextStyle(
                          fontSize: 16,
                          color: Colors.black,
                          fontWeight: getFontWeight(context),
                          fontFamily: getFamilyName(context)),
                    ),
                    time: Duration(milliseconds: 100),
                    delay: Duration(milliseconds: 50),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
