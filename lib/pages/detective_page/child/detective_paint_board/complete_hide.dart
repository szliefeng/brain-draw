import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CompleteHide extends StatelessWidget {
  final Widget child;

  CompleteHide({@required this.child});

  @override
  Widget build(BuildContext context) {
    return Selector<DetectivePaintBoardModel, bool>(
      builder: (_, isComplete, child) => AnimatedSwitcher(
        duration: const Duration(milliseconds: 150),
        child: Visibility(
          key: ValueKey(isComplete),
          visible: !isComplete,
          child: child,
        ),
      ),
      selector: (_, model) => model.isComplete,
      child: child,
    );
  }
}
