import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/pages/detective_page/child/top_cartoon.dart';
import 'package:bestBrain/pages/detective_page/child/top_cartoon_message_box.dart';
import 'package:bestBrain/pages/detective_page/child/top_home.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'top_level_message_box.dart';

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
          left: 16,
          top: 5,
          child: TopHome(),
        ),
        Positioned(
          left: 64,
          right: 64,
          top: 13,
          child: TopLevelMessageBox(),
        ),
      ],
    );
  }
}
