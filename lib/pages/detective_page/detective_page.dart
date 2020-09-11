import 'package:bestBrain/model/provider/detective_model.dart';
import 'package:bestBrain/pages/detective_page/child/top_cartoon_message_box.dart';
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

    return WillPopScope(
        child: Scaffold(
          backgroundColor: HexColor('#F1F1F1'),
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
                  left: 45,
                  right: MediaQuery.of(context).size.width / 4,
                  top: 65,
                  child: TopCartoonMessageBox(),
                ),
                CompleteContainer(),
              ],
            ),
          ),
        ),
        onWillPop: () async {
          model.logic.onHome();
          return false;
        });
  }
}
