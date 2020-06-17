import 'package:bestBrain/utils/game_helper.dart';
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
                            Image.asset(R.assetsImagesGameViewportBg),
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
      height: 79,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
              onTap: () {
                Provider.of<GameModel>(context, listen: false).onClear();
              },
              child: Image.asset(R.assetsImagesGameClearButton, width: 54, height: 79)),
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
        child: GestureDetector(
            onTap: () {
              model.usingTips();
            },
            child: Image.asset(R.assetsImagesGameHintButton, width: 54, height: 79)),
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
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: 1000));
    _animation = Tween(begin: 1 / 12, end: 1 / 6).animate(_controller);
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
              top: model.lastOffset?.dy ?? 0 - 120.0,
              child: Offstage(
                offstage: model.device == null ? true : false,
                child: RotationTransition(
                  alignment: Alignment.bottomLeft,
                  turns: _animation,
                  child: Container(
                    width: 50,
                    height: 120,
                    color: Colors.red,
                  ),
                ),
              ),
            ));
  }
}
