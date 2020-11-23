import 'package:bestBrain/model/provider/jail_model.dart';
import 'package:bestBrain/pages/jail_page/child/bottom_container.dart';
import 'package:bestBrain/pages/jail_page/child/jail_bg.dart';
import 'package:bestBrain/pages/jail_page/child/jail_people.dart';
import 'package:bestBrain/widgets/game_top_cartoon.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'child/jail_top.dart';

class JailPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<JailModel>(context, listen: false)..setContext(context);

    return WillPopScope(
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        body: JailBg(
          child: Stack(
            children: <Widget>[
              SafeArea(
                bottom: false,
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    JailPeople(),
                    Align(
                      alignment: Alignment.topLeft,
                      child: GameTopCartoon(isGamePage: false,),
                    ),
                    JailTop(),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: BottomContainer(),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      onWillPop: () async {
        model.logic.onHome();
        return false;
      },
    );
  }
}
