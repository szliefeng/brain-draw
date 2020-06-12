import 'package:flutter/material.dart';
import 'package:flutterhappydemo/model/provider/game_model.dart';
import 'package:flutterhappydemo/model/provider/paint_board_model.dart';
import 'package:flutterhappydemo/widgets/paint_board.dart';
import 'package:provider/provider.dart';

class GamePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<GameModel>(context, listen: false)..setContext(context);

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
              onPressed: () => model.logic.onClear(),
              child: Text('clear'),
            ),
          ],
        ),
      ),
    );
  }
}
