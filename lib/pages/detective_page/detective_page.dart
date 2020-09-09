import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:bestBrain/widgets/detective_paint_board/detective_paint_board.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

class DetectivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<DetectiveModel>(context, listen: false).setContext(context);

    return Scaffold(
      backgroundColor: HexColor('#F1F1F1'),
      resizeToAvoidBottomPadding: false,
      body: SafeArea(
        bottom: false,
        child: Stack(
          fit: StackFit.expand,
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(top: 86),
              child: DetectivePaintBoard(),
            ),
            Positioned(
              left: -38,
              top: 5,
              child: GameTopBarCartoon(),
            ),
          ],
        ),
      ),
    );
  }
}
