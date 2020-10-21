import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/pages/home_ball_page/child/ball_grid_view.dart';
import 'package:flutter/material.dart';

class BallPageView extends StatelessWidget {
  final PageController controller;

  BallPageView({this.controller});

  @override
  Widget build(BuildContext context) {
    return PageView.builder(
      physics: BouncingScrollPhysics(),
      controller: controller,
      itemCount: (gameBallList.length / 9).ceil(),
      itemBuilder: (context, index) => BallGridView(index),
    );
  }
}
