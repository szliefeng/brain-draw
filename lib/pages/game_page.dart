import 'package:bestBrain/utils/game_helper.dart';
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

class GamePage extends StatelessWidget {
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
                  SizedBox(height: 29),
                  TopBarWidget(),
                  SizedBox(height: 19),
                  Expanded(
                    flex: 1,
                    child: Center(
                        child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12),
                      child: AspectRatio(
                          aspectRatio: GameHelper.materialWidth / GameHelper.materialHeight,
                          child: Stack(fit: StackFit.expand, children: [
                            Selector<GameModel, GameStatus>(
                                selector: (context, model) => model.gameStatus,
                                builder: (context, status, child) => FlareGameView()),
                            PaintBoard(),
                          ])),
                    )),
                  ),
                  SizedBox(height: 31),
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
      height: 36,
      child: Stack(
        children: [
          Positioned(
            left: 16,
            child: GestureDetector(
              onTap: () {
                Navigator.of(context).pop();
              },
              child: Image.asset(R.assetsImagesGameBack, width: 36, height: 36),
            ),
          ),
          Align(
              alignment: Alignment.center,
              child: Selector<GameModel, int>(
                selector: (context, model) => model.customsPass,
                builder: (context, pass, child) => Text(
                  "LEVEL ${pass + 1}",
                  style: TextStyle(color: Colors.black, fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ))
        ],
      ),
    );
  }
}

class BottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                height: 79,
                width: 79,
                child: FlareView(
                  "assets/animations/xiangpica.flr",
                  "xiangpica",
                  onclick: () {
                    if (Provider.of<GameModel>(context, listen: false).gameStatus == GameStatus.correct) {
                      return;
                    }
                    Provider.of<GameModel>(context, listen: false).gameStatus = GameStatus.normal;
                    Provider.of<GameModel>(context, listen: false).onClear();
                  },
                ),
              ),
              Text(
                "CLEAR",
                style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
              )
            ],
          ),
          Selector<GameModel, GameStatus>(
              selector: (context, model) => model.gameStatus,
              builder: (context, gameStatus, child) => HintAnimationWidget()),
        ],
      ),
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
                  model.usingTips();
                },
              ),
            ),
            Text(
              "HINT",
              style: TextStyle(fontSize: 16, color: Colors.black, fontWeight: FontWeight.bold),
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
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 600));
    _animation = Tween(begin: 0.0, end: 1 / 8).animate(_controller);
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
              left: model.lastOffset?.dx,
              top: model.lastOffset?.dy ?? 0 - 140.0,
              child: Offstage(
                offstage: model.device == null ? true : false,
                child: RotationTransition(
                    alignment: Alignment.bottomLeft,
                    turns: _animation,
                    child: Image.asset(R.assetsImagesGamePencil, width: 29, height: 140)),
              ),
            ));
  }
}

class FlareGameView extends StatefulWidget {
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
              animation: model.gameStatus == GameStatus.correct ? "Hit" : "Default Duplicate",
            ),
    );
  }
}
