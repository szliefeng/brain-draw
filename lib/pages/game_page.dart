import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/widgets/paint_board.dart';
import 'package:bestBrain/model/provider/game_model.dart';

class GamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffF1F1F1),
      body: SafeArea(
        child: Container(
          width: double.infinity,
          child: Column(
            children: <Widget>[
              SizedBox(height: 29),
              TopBarWidget(),
              SizedBox(height: 10),
              GameAnswerWidget(),
              Expanded(
                flex: 1,
                child: Center(
                    child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 12),
                  child: AspectRatio(
                      aspectRatio: 334 / 411,
                      child: Stack(fit: StackFit.expand, children: [
                        Image.asset(R.assetsImagesGameViewportBg),
                        PaintBoard()
                      ])),
                )),
              ),
              SizedBox(height: 31),
              BottomOperateWidget(),
              SizedBox(height: 10),
              SizedBox(height: Device.get().isTablet ? 100 : 50)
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
//          Positioned(
//            left: 16,
//            child: GestureDetector(
//              onTap: () {
//                Navigator.of(context).pop();
//              },
//              child: Image.asset(R.assetsImagesGameBack, width: 36, height: 36),
//            ),
//          ),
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

class GameAnswerWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, String>(
      selector: (context, model) => model.gameProfile?.answer,
      builder: (context, answer, child) => Text(
        answer ?? "",
        style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.deepPurple),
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
//          Image.asset(R.assetsImagesGameHintButton, width: 54, height: 79),
        ],
      ),
    );
  }
}
