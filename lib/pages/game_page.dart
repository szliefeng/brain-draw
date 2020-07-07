import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/remove_ad_dialog.dart';
import 'package:bestBrain/dialog/skip_dialog.dart';
import 'package:bestBrain/dialog/store_dialog.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:bestBrain/widgets/hand_tip_widget.dart';
import 'package:bestBrain/widgets/my_slide_transition.dart';
import 'package:bestBrain/widgets/stroke_text_widget.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';

import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:flutter_umplus/flutter_umplus.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/widgets/paint_board.dart';
import 'package:bestBrain/model/provider/game_model.dart';
import 'package:bestBrain/model/provider/paint_board_model.dart';
import 'package:bestBrain/r.dart';

class GamePage extends StatefulWidget {
  @override
  _GamePageState createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> with WidgetsBindingObserver {
  AudioPlayer _player;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_game_page");
    WidgetsBinding.instance.addObserver(this);
    MusicPlayUtil.playBackgroundMusic(context).then((player) {
      umengEvent(name: "play_game_music");
      _player = player;
    });
  }

  @override
  void dispose() {
    _player?.pause();
    _player?.release();
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    debugPrint("state --> $state");
    if (state == AppLifecycleState.paused || state == AppLifecycleState.inactive) {
      _player?.pause();
    } else if (state == AppLifecycleState.resumed) {
      _player?.resume();
    }
    super.didChangeAppLifecycleState(state);
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: ()async{
        if (Provider.of<GameModel>(context, listen: false).gameStatus != GameStatus.correct) {
          FlutterUmplus.failLevel(Provider.of<GameModel>(context, listen: false).gameProfile.umentTag);
        }
        return true;
      },
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Color(0xffF1F1F1),
        body: SafeArea(
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: <Widget>[
                  SizedBox(height: 69),
                  Expanded(
                    flex: 1,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: AspectRatio(
                              aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: FlareGameView(),
                                  ),
                                  Align(
                                    alignment: Alignment(0.8, 0.1),
                                    child: Selector<GameModel, bool>(
                                        selector: (context, model) =>
                                            model.customsPass == 0 && model.gameStatus != GameStatus.correct,
                                        builder: (context, isShow, child) => isShow
                                            ? DelayShowBox(
                                                child: HandTipWidget(),
                                                delay: Duration(milliseconds: 500),
                                              )
                                            : Container()),
                                  ),
                                ],
                              )),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 130),
                  SizedBox(height: Device.get().isTablet ? 100 : 50)
                ],
              ),
              Selector<GameModel, bool>(
                  selector: (context, model) => model.isShowHitAnimation(),
                  builder: (context, isShow, child) => CongratulationsWidget()),
              Positioned.fill(
                child: PaintBoard(),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: TopBarWidget(),
              ),
              Positioned(
                right: 16,
                top: 16,
                child: Selector<GlobalModel, int>(
                    selector: (context, model) => model.tipCount,
                    builder: (context, count, child) => Visibility(visible: count == 0, child: _StoreWidget())),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 10.0 + (Device.get().isTablet ? 100 : 50),
                child: BottomOperateWidget(),
              ),
              Positioned(
                bottom: 23 + 79 + (Device.get().isTablet ? 100 : 50).toDouble(),
                right: (MediaQuery.of(context).size.width - 53 * 2) / 4,
                child: HintTipWidget(),
              ),
              Positioned(
                bottom: 23 + 79 + (Device.get().isTablet ? 100 : 50).toDouble(),
                left: (MediaQuery.of(context).size.width - 53 * 2) / 4 - 10,
                child: DrawTipWidget(),
              ),
              PenAnimationWidget(),
            ],
          ),
        ),
      ),
    );
  }
}

class _StoreWidget extends StatelessWidget {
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

class TopBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 64,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            top: 22,
            child: ClickScaleWidget(
                onTap: () async {
                  umengEvent(name: "game_back");
                  MusicPlayUtil.playButtonMusic(context);
                  await showInterstitialFuture(context);
                  if (Provider.of<GameModel>(context, listen: false).gameStatus != GameStatus.correct) {
                    FlutterUmplus.failLevel(Provider.of<GameModel>(context, listen: false).gameProfile.umentTag);
                  }
                  Navigator.of(context).pop();
                },
                scale: 0.9,
                width: 32,
                height: 32,
                child: Image.asset(R.assetsImagesGameBack)),
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Selector<GameModel, int>(
                  selector: (context, model) => model.customsPass,
                  builder: (context, pass, child) => Text(
                        S.of(context).game_level(pass + 1),
                        style: TextStyle(fontSize: 30, color: Color(0xff2b2b2b), fontFamily: "baloob"),
                      ))),
          Positioned(
              right: 16,
              top: 20,
              child: Selector<GlobalModel, int>(
                  selector: (context, model) => model.tipCount,
                  builder: (context, count, child) => Container(
                        width: 72,
                        height: 36,
                        child: Stack(
                          children: [
                            Positioned(
                              right: 0,
                              top: 5,
                              child: Container(
                                width: 56,
                                height: 26,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(color: Colors.black, width: 1),
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(24), bottomRight: Radius.circular(24))),
                                child: Text(
                                  "$count",
                                  style: TextStyle(fontSize: 18, fontFamily: "baloob"),
                                ),
                              ),
                            ),
                            Image.asset(R.assetsImagesStoreLightBulb, width: 36, height: 36),
                          ],
                        ),
                      )))
        ],
      ),
    );
  }
}

class BottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120,
      child: Selector<GameModel, GameStatus>(
        selector: (context, model) => model.gameStatus,
        builder: (context, status, child) => status == GameStatus.correct
            ? DelayShowBox(child: NextLevelWidget(), time: Duration(milliseconds: 650))
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ClearWidget(),
                  SkipWidget(),
                  Selector<GameModel, GameStatus>(
                      selector: (context, model) => model.gameStatus,
                      builder: (context, gameStatus, child) => HintWidget()),
                ],
              ),
      ),
    );
  }
}

class CongratulationsWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return model.isShowHitAnimation()
        ? FlareActor(
            "assets/animations/congratulations.flr",
            alignment: Alignment.center,
            fit: BoxFit.cover,
            animation: "congratulations",
          )
        : Container();
  }
}

class NextLevelWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      child: Column(
        children: [
          Image.asset(R.assetsImagesGameBingo, width: 145, height: 31),
          SizedBox(height: 10),
          ClickScaleWidget(
              onTap: () async {
                MusicPlayUtil.playButtonMusic(context);
                await showInterstitialFuture(context);
                Provider.of<GameModel>(context, listen: false).nextLevel(context);
              },
              scale: 0.9,
              width: 145,
              height: 74,
              child: Image.asset(R.assetsImagesNextLevel)),
        ],
      ),
    );
  }
}

class SkipWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    void _skipClick() async {
      var bool = await Provider.of<GlobalModel>(context, listen: false).logic.reduceTipCount(2);
      if (bool) {
        debugPrint("跳过成功");
        FlutterUmplus.finishLevel(Provider.of<GameModel>(context, listen: false).gameProfile.umentTag);
        Provider.of<GameModel>(context, listen: false).nextLevel(context);

        var spUtil = await SpUtil.instance;
        spUtil.putBool(SharedPreferencesKeys.isShowSkipDialog, true);
      } else {
        PageConfig.instance.startStorePage(context);
      }
    }

    return GestureDetector(
      onTap: () async {
        umengEvent(name: "click_game_skip");
        MusicPlayUtil.playButtonMusic(context);

        //TODO 只显示一次跳过弹窗
        var spUtil = await SpUtil.instance;
        if (!(spUtil.getBool(SharedPreferencesKeys.isShowSkipDialog) ?? false)) {
          showSkipDialog(context, skipClick: () {
            FlutterUmplus.finishLevel(Provider.of<GameModel>(context, listen: false).gameProfile.umentTag);
            Provider.of<GameModel>(context, listen: false).nextLevel(context);
          });
        } else {
          _skipClick();
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
              height: 79,
              width: 79,
              alignment: Alignment.center,
              child: Image.asset(R.assetsImagesSkipButton, width: 52, height: 52, fit: BoxFit.contain)),
          DelayShowBox(
            child: Text(
              "SKIP",
              style: TextStyle(fontSize: 16, color: Colors.black, fontFamily: "baloob"),
            ),
            time: Duration(milliseconds: 100),
            delay: Duration(milliseconds: 50),
          )
        ],
      ),
    );
  }
}

class ClearWidget extends StatefulWidget {
  @override
  _ClearWidgetState createState() => _ClearWidgetState();
}

class _ClearWidgetState extends State<ClearWidget> {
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
        MusicPlayUtil.playButtonMusic(context);
        Provider.of<GameModel>(context, listen: false).gameStatus = GameStatus.normal;
        Provider.of<GameModel>(context, listen: false).onClear();
        _controls.play("xiangpica", mixSeconds: 0.0);
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 79,
            width: 79,
            child: FlareView(
              "assets/animations/xiangpica.flr",
              controls: _controls,
            ),
          ),
          DelayShowBox(
            child: Text(
              S.of(context).game_clear,
              style: TextStyle(fontSize: 16, color: Colors.black, fontFamily: "baloob"),
            ),
            time: Duration(milliseconds: 100),
            delay: Duration(milliseconds: 50),
          )
        ],
      ),
    );
  }
}

class HintWidget extends StatefulWidget {
  @override
  _HintWidgetState createState() => _HintWidgetState();
}

class _HintWidgetState extends State<HintWidget> with SingleTickerProviderStateMixin {
  FlareControls _controls;

  @override
  void initState() {
    super.initState();
    _controls = FlareControls();
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return GestureDetector(
      onTap: () async {
        MusicPlayUtil.playButtonMusic(context);
        var bool = await model.usingTips(context);
        if (!bool) {
          return;
        }
        _controls.play("light bulb", mixSeconds: 0.0);
      },
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 79,
                width: 79,
                child: FlareView(
                  "assets/animations/light_bulb.flr",
                  controls: _controls,
                  nextPlayAnimationName: model.gameStatus == GameStatus.error ? "shake" : "static",
                ),
              ),
              DelayShowBox(
                child: Text(
                  S.of(context).game_hint,
                  style: TextStyle(fontSize: 16, color: Colors.black, fontFamily: "baloob"),
                ),
                time: Duration(milliseconds: 100),
                delay: Duration(milliseconds: 50),
              )
            ],
          ),
        ],
      ),
    );
  }
}

class PenAnimationWidget extends StatefulWidget {
  @override
  _PenAnimationWidgetState createState() => _PenAnimationWidgetState();
}

class _PenAnimationWidgetState extends State<PenAnimationWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 550));
    _animation = Tween(begin: 0.03, end: 1 / 12).animate(_controller);
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<PaintBoardModel>(
        builder: (context, model, child) => Positioned(
              left: model.lastOffset.dx - 23,
              top: model.lastOffset.dy - 224,
              child: Visibility(
                visible: model.device == null ? false : true,
                child: RotationTransition(
                    alignment: Alignment.bottomCenter,
                    turns: _animation,
                    child: Image.asset(R.assetsImagesGamePencil, width: 46, height: 224)),
              ),
            ));
  }
}

class FlareGameView extends StatefulWidget {
  FlareGameView({Key key}) : super(key: key);

  @override
  _FlareGameViewState createState() => _FlareGameViewState();
}

class _FlareGameViewState extends State<FlareGameView> {
  bool _isFlrAnimation(String name) {
    var last = name.split(".").last;
    if (last == "flr") {
      return true;
    }
    return false;
  }

  String replaceEffect(String effect) {
    return effect.replaceAll("normal", "correct");
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<GameModel>(builder: (context, model, child) {
      //TODO 有些关卡要播放一次震动
//      if (model.isShowHitAnimation() && isRelease) {
//        MusicPlayUtil.onceVibration(context);
//      }
      return AnimatedSwitcher(
        key: model.gameEffectKey,
        transitionBuilder: (child, transitions) {
          return MySlideTransition(
            child: child,
            direction: AxisDirection.left,
            position: transitions,
          );
        },
        duration: Duration(milliseconds: 250),
        child: model.gameProfile?.animationEffect == null
            ? Container()
            : Container(
                alignment: Alignment.center,
                key: ValueKey("level ${model.customsPass}"),
                child: _isFlrAnimation(model.gameProfile?.animationEffect)
                    ? FlareActor(
                        model.gameProfile?.animationEffect,
                        alignment: Alignment.center,
                        fit: BoxFit.contain,
                        animation: model.isShowHitAnimation() ? "2" : "1",
                      )
                    : AnimatedSwitcher(
                        duration: Duration(milliseconds: 150),
                        transitionBuilder: (child, transitions) {
                          return FadeTransition(
                            opacity: transitions,
                            child: child,
                          );
                        },
                        child: Container(
                          key: ValueKey(model.isShowHitAnimation()
                              ? replaceEffect(model.gameProfile?.animationEffect)
                              : model.gameProfile?.animationEffect),
                          child: Image.asset(
                              model.isShowHitAnimation()
                                  ? replaceEffect(model.gameProfile?.animationEffect)
                                  : model.gameProfile?.animationEffect,
                              fit: BoxFit.contain,
                              gaplessPlayback: true,
                              alignment: Alignment.center),
                        ),
                      ),
              ),
      );
    });
  }
}

class HintTipWidget extends StatefulWidget {
  @override
  _HintTipWidgetState createState() => _HintTipWidgetState();
}

class _HintTipWidgetState extends State<HintTipWidget> {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      selector: (context, model) => model.isNoMoreTip,
      builder: (context, isNoTip, child) => Visibility(
        visible: isNoTip,
        child: Container(
          width: 141,
          height: 60,
          alignment: Alignment(0, -0.2),
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesNoMoreTips))),
          child: Text(
            S.of(context).noMoreTips,
            style: TextStyle(fontFamily: "baloob", fontSize: 16, color: Colors.black),
          ),
        ),
      ),
    );
  }
}

class DrawTipWidget extends StatefulWidget {
  @override
  _DrawTipWidgetState createState() => _DrawTipWidgetState();
}

class _DrawTipWidgetState extends State<DrawTipWidget> {
  String _getTip(DrawTipStatus status) {
    if (status == DrawTipStatus.wrong) {
      return "Wrong answer!";
    } else if (status == DrawTipStatus.correctButLocationWrong) {
      return "Correct, but wrong location!";
    }
    return "";
  }

  String _getTipImage(DrawTipStatus status) {
    if (status == DrawTipStatus.wrong) {
      return R.assetsImagesDrawErrorTips;
    } else if (status == DrawTipStatus.correctButLocationWrong) {
      return R.assetsImagesCorrectWrongLocation;
    }
    return "";
  }

  double _getTipWidth(DrawTipStatus status) {
    if (status == DrawTipStatus.wrong) {
      return 163;
    } else if (status == DrawTipStatus.correctButLocationWrong) {
      return 215;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, DrawTipStatus>(
      selector: (context, model) => model.drawTipStatus,
      builder: (context, drawTipStatus, child) => Visibility(
        visible: drawTipStatus != DrawTipStatus.noTip,
        child: Container(
          width: _getTipWidth(drawTipStatus),
          height: 60,
          alignment: Alignment(0, -0.2),
          decoration: BoxDecoration(image: DecorationImage(image: AssetImage(_getTipImage(drawTipStatus)))),
          child: Text(
            _getTip(drawTipStatus),
            style: TextStyle(fontFamily: "baloob", fontSize: 15, color: Colors.black),
          ),
        ),
      ),
    );
  }
}
