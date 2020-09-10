import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CompleteHide extends StatelessWidget {
  final Widget child;

  CompleteHide({@required this.child});

  @override
  Widget build(BuildContext context) {
    return Selector<DetectivePaintBoardModel, bool>(
      builder: (_, isComplete, child) => Visibility(
        visible: !isComplete,
        child: child,
      ),
      selector: (_, model) => model.isComplete,
      child: child,
    );
  }
}
