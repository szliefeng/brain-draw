import 'package:flutter/material.dart';
import 'package:flutterhappydemo/widgets/paint_board.dart';
import 'package:provider/provider.dart';

import 'model/provider/game_model.dart';

class GamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        child: Column(
          children: <Widget>[
            Expanded(
              child: PaintBoard(),
            ),
            Container(
              height: 50,
              child: Selector<GameModel, String>(
                builder: (_, text, child) => Text('识别到的文字: $text'),
                selector: (_, model) => model.text,
              ),
            ),
            RaisedButton(
              onPressed: () => Provider.of<GameModel>(context,listen: false).onClear(),
              child: Text('clear'),
            ),
          ],
        ),
      ),
    );
  }
}
