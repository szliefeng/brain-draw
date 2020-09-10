import 'package:bestBrain/model/provider/color_paint_board.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class TopTool extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned(
          left: 8.5,
          top: 10,
          child: _Undo(),
        ),
      ],
    );
  }
}

class _Undo extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => Provider.of<ColorPaintBoardModel>(context, listen: false).logic.undo(),
      child: Selector<ColorPaintBoardModel, bool>(
        builder: (_, undo, child) => Image.asset(
          undo ? R.assetsImagesIcUndo : R.assetsImagesIcUndoGray,
          width: 43,
        ),
        selector: (_, model) => model.previousPicture != null,
      ),
    );
  }
}

class _Progress extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return InkWell();
  }
}

class _Button extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
