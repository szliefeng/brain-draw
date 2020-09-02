import 'dart:math';

import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/pages/game_page/game_bottom_operate_widget.dart';
import 'package:bestBrain/pages/game_page/game_congratulations_widget.dart';
import 'package:bestBrain/pages/game_page/game_hint_change_widget.dart';
import 'package:bestBrain/pages/game_page/game_level_title_widget.dart';
import 'package:bestBrain/pages/game_page/game_pen_animation_widget.dart';
import 'package:bestBrain/pages/game_page/game_top_bar_widget.dart';
import 'package:flutter/material.dart';

import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';

import 'package:bestBrain/model/provider/game_model/game_model.dart';

class BallsMainWidget extends StatefulWidget {
  final String isBackHome;

  BallsMainWidget({this.isBackHome});

  @override
  _BallsMainWidgetState createState() => _BallsMainWidgetState();
}

class _BallsMainWidgetState extends State<BallsMainWidget> with WidgetsBindingObserver {
  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Positioned(
          top: 90,
          bottom: min(100.0, MediaQuery.of(context).size.height / 7) + 10.0 + (Device.get().isTablet ? 100 : 50),
          left: 0,
          right: 0,
          child: SafeArea(
            child: Container(
              color: Colors.red,
            ),
          ),
        ),
        Selector<GameModel, bool>(
            selector: (context, model) => model.isGameStatusCorrect,
            builder: (context, isShow, child) => GameCongratulationsWidget()),
        Align(
          alignment: Alignment.topCenter,
          child: GameTopBarWidget(widget.isBackHome),
        ),
        Align(
          alignment: Alignment.topCenter,
          child: Padding(
            padding: EdgeInsets.only(top: 60, left: 40, right: 40),
            child: GameLevelTitleWidget(),
          ),
        ),
        Positioned(
          left: 0,
          right: 0,
          bottom: 10.0 + (Device.get().isTablet ? 100 : 50),
          child: GameBottomOperateWidget(),
        ),
        Positioned(
          bottom: 80 + (Device.get().isTablet ? 100 : 50).toDouble(),
          right: (MediaQuery.of(context).size.width - 79 * 2) / 4,
          child: Selector<GlobalModel, int>(
              selector: (context, model) => model.tipCount,
              builder: (context, tipCount, child) => GameHintChangeWidget()),
        ),
        GamePenAnimationWidget(),
        Align(
          alignment: Alignment.centerLeft,
          child: RaisedButton(
            onPressed: () {
              Provider.of<GameModel>(context,listen: false).ballsLevelModel.answerCorrect();
            },
            child: Text(
              "correct"
            ),
          ),
        )
      ],
    );
  }
}
