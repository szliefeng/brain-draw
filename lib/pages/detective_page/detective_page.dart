import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/pages/detective_page/child/top_cartoon_message_box.dart';
import 'package:bestBrain/widgets/game_pen.dart';
import 'package:flutter/material.dart';
import 'package:native_color/native_color.dart';
import 'package:provider/provider.dart';

import 'child/complete/complete_container.dart';
import 'child/detective_content.dart';
import 'child/top_cartoon.dart';
import 'child/top_home.dart';

class DetectivePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<DetectiveModel>(context, listen: false)..setContext(context);
    Provider.of<AdMobModel>(context, listen: false).setContext(context);

    return WillPopScope(
        child: GamePen(
          child: Scaffold(
            backgroundColor: HexColor('#EDEDED'),
            resizeToAvoidBottomPadding: false,
            body: SafeArea(
              bottom: false,
              child: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Padding(
                    padding: EdgeInsets.only(top: 86),
                    child: DetectiveContent(),
                  ),
                  Positioned(
                    left: -38,
                    top: 5,
                    child: TopCartoon(),
                  ),
                  Positioned(
                    right: 16,
                    top: 5,
                    child: TopHome(),
                  ),
                  Positioned(
                    left: 60,
                    right: 60,
                    top: 13,
                    child: TopCartoonMessageBox(),
                  ),
                  CompleteContainer(),
                ],
              ),
            ),
          ),
        ),
        onWillPop: () async {
          model.logic.onHome();
          return false;
        });
  }
}
