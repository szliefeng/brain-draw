import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/pages/detective_page/child/top_cartoon_message_box.dart';
import 'package:bestBrain/pages/detective_page/child/top_home.dart';
import 'package:bestBrain/widgets/game_top_cartoon.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'top_level_message_box.dart';
import 'package:flutter_screenutil/size_extension.dart';

class DetectiveTop extends StatelessWidget {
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
        Positioned(
          left: 60.w,
          right: 60.w,
          top: 13.w,
          child: TopCartoonMessageBox(),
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
        Positioned(
          left: 64.w,
          right: 64.w,
          top: 13.w,
          child: TopLevelMessageBox(),
        ),
      ],
    );
  }
}
