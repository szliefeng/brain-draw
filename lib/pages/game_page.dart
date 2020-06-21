import 'package:audioplayers/audioplayers.dart';
import 'package:bestBrain/dialog/remove_ad_dialog.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/delay_show_box.dart';
import 'package:bestBrain/widgets/flare_view.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flare_flutter/flare_controls.dart';
import 'package:flutter/material.dart';

import 'package:flutter_device_type/flutter_device_type.dart';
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
    WidgetsBinding.instance.addObserver(this);
    MusicPlayUtil.playBackgroundMusic(context).then((player) {
      _player = player;
    });
  }

  @override
  void dispose() {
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
    return Scaffold(
      backgroundColor: Color(0xffF1F1F1),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Column(
                children: <Widget>[
                  TopBarWidget(),
                  SizedBox(height: 5),
                  Expanded(
                    flex: 1,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: AspectRatio(
                              aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
                              child: Selector<GameModel, bool>(
                                  selector: (context, model) => model.isShowHitAnimation(),
                                  builder: (context, status, child) => FlareGameView(
                                      key: Provider.of<GameModel>(context, listen: false).gameEffectKey))),
                        ),
                        PaintBoard()
                      ],
                    ),
                  ),
                  BottomOperateWidget(),
                  SizedBox(height: 10),
                  SizedBox(height: Device.get().isTablet ? 100 : 50)
                ],
              ),
              PenAnimationWidget(),
            ],
          ),
        ),
      ),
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
            top: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Image.asset(R.assetsImagesGameBack, width: 44, height: 44),
            ),
          ),
          Align(
              alignment: Alignment.bottomCenter,
              child: Selector<GameModel, int>(
                selector: (context, model) => model.customsPass,
                builder: (context, pass, child) => Text(
                  "LEVEL ${pass + 1}",
                  style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              )),
          Positioned(
            right: 16,
            top: 16,
            child: GestureDetector(
                onTap: () {
                  showRemoveAdDialog(context);
                },
                child: Image.asset(R.assetsImagesHomeRemoveAd, width: 44, height: 44)),
          )
        ],
      ),
    );
  }
}

class BottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Selector<GameModel, GameStatus>(
        selector: (context, model) => model.gameStatus,
        builder: (context, status, child) => status == GameStatus.correct
            ? NextLevelWidget()
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  ClearWidget(),
                  Selector<GameModel, GameStatus>(
                      selector: (context, model) => model.gameStatus,
                      builder: (context, gameStatus, child) => HintAnimationWidget()),
                ],
              ),
      ),
    );
  }
}

class NextLevelWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Provider.of<GameModel>(context, listen: false).nextLevel();
      },
      child: Container(
        height: 79,
        child: Text(
          "Next",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.black),
        ),
      ),
    );
  }
}

class ClearWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 79,
          width: 79,
          child: FlareView(
            "assets/animations/xiangpica.flr",
            "xiangpica",
            onclick: () {
              Provider.of<GameModel>(context, listen: false).gameStatus = GameStatus.normal;
              Provider.of<GameModel>(context, listen: false).onClear();
              return true;
            },
          ),
        ),
        DelayShowBox(
          child: Text(
            "CLEAR",
            style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
          ),
          delay: Duration(milliseconds: 500),
        )
      ],
    );
  }
}

class HintAnimationWidget extends StatefulWidget {
  @override
  _HintAnimationWidgetState createState() => _HintAnimationWidgetState();
}

class _HintAnimationWidgetState extends State<HintAnimationWidget> with SingleTickerProviderStateMixin {
  AnimationController _controller;

  Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _animation = Tween(begin: -8.0, end: 8.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    if (model.gameStatus == GameStatus.error) {
      _controller.repeat(reverse: true);
    } else {
      _controller.reset();
    }
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) => Transform.translate(
        offset: Offset(_animation.value, 0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 79,
              width: 79,
              child: FlareView(
                "assets/animations/light_bulb.flr",
                "light bulb",
                onclick: () {
                  return model.usingTips();
                },
              ),
            ),
            DelayShowBox(
              child: Text(
                "HINT",
                style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
              ),
              delay: Duration(milliseconds: 500),
            )
          ],
        ),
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
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    _animation = Tween(begin: -1 / 12, end: 1 / 12).animate(_controller);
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
              left: model.lastOffset.dx - 0,
              top: model.lastOffset.dy + 29 + 36 + 5 - 224,
              child: Offstage(
                offstage: model.device == null ? true : false,
                child: RotationTransition(
                    alignment: Alignment.bottomLeft,
                    turns: _animation,
                    child: Image.asset(R.assetsImagesGamePencil, width: 46.4, height: 224)),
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
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false);
    return Selector<GameModel, String>(
      selector: (context, model) => model.gameProfile?.animationEffect,
      builder: (context, effect, child) => effect == null
          ? Container()
          : FlareActor(
              effect,
              alignment: Alignment.center,
              fit: BoxFit.contain,
              animation: model.isShowHitAnimation() ? "2" : "1",
            ),
    );
  }
}
