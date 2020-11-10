import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/pages/jail_page/child/top_home.dart';
import 'package:bestBrain/widgets/game_top_cartoon.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class JailTop extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, bool>(
      builder: (_, isShowCartoon, child) => isShowCartoon ? _Top1() : _Top2(),
      selector: (_, model) => model.isShowCartoon,
    );
  }
}

class _Top1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Align(
          alignment: Alignment.topLeft,
          child: GameTopCartoon(),
        ),
        Positioned(
          right: 16.w,
          top: 5.w,
          child: TopHome(),
        ),
      ],
    );
  }
}

class _Top2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned(
          left: 16.w,
          top: 5.w,
          child: TopHome(),
        ),
      ],
    );
  }
}
