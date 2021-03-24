import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'base_erase_image_painter.dart';

class EraseImagePainter extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var model = Provider.of<EraseItemModel>(context, listen: false)..setContext(context);

    return RepaintBoundary(
      child: CustomPaint(
        painter: _EraseImagePainter(model),
      ),
    );
  }
}

class _EraseImagePainter extends BaseEraseImagePainter {
  _EraseImagePainter(EraseItemModel model) : super(model);

  @override
  void preDrawImage(Canvas canvas, Size size, Offset offset, double scale) {}
}
