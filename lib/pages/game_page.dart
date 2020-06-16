import 'package:flutter/material.dart';

import 'package:provider/provider.dart';

import 'package:bestBrain/widgets/paint_board.dart';
import 'package:bestBrain/model/provider/game_model.dart';

class GamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Container(
          width: double.infinity,
          child: Column(
            children: <Widget>[
              Expanded(
                flex: 1,
                child: Stack(
                    fit: StackFit.loose,
                    children: [
                      AspectRatio(aspectRatio: 360 / 640, child: PaintBoard())
                    ]),
              ),
              Container(
                height: 50,
                child: Selector<GameModel, String>(
                  builder: (_, text, child) => Text('识别到的文字: $text'),
                  selector: (_, model) => model.text,
                ),
              ),
              RaisedButton(
                onPressed: () => Provider.of<GameModel>(context, listen: false).onClear(),
                child: Text('clear'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
