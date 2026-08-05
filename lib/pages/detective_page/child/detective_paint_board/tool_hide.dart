import 'package:bestBrain/model/provider/detective_paint_board_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ToolHide extends StatelessWidget {
  final Widget child;
  final Duration duration;

  ToolHide({required this.child, this.duration = const Duration(milliseconds: 500)});

  @override
  Widget build(BuildContext context) {
    return Selector<DetectivePaintBoardModel, bool>(
      builder: (_, isShowTool, child) => AnimatedSwitcher(
        duration: duration,
        child: Visibility(
          key: ValueKey(isShowTool),
          visible: isShowTool,
          child: child!,
        ),
      ),
      selector: (_, model) => model.isShowTool,
      child: child,
    );
  }
}
