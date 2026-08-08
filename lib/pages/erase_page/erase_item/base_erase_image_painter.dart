import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:flutter/material.dart';

abstract class BaseEraseImagePainter extends CustomPainter {
  final EraseItemModel model;
  final Rect gameContainerRect;

  ///需要被擦除的图片的paint
late   Paint _imagePaint;

  ///橡皮擦的paint
late   Paint _erasePaint;

  BaseEraseImagePainter(this.model, this.gameContainerRect, {Listenable? listenable}) : super(repaint: Listenable.merge([model, model.tipAnimation, listenable])) {
    _imagePaint = Paint()..isAntiAlias = true;
    _erasePaint = Paint()
      ..isAntiAlias = true
      ..color = Colors.transparent
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = strokeWidth
      ..blendMode = BlendMode.src;
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(null, Paint());

    final image = model.image;
    if (image != null) {
      var imageRect = Rect.fromLTWH(0, 0, image.width.toDouble(), image.height.toDouble());
      var targetRect = Rect.fromLTWH(gameContainerRect.left, gameContainerRect.top, gameContainerRect.width, gameContainerRect.height);

      final tipAnimation = model.tipAnimation;
      if (tipAnimation != null) _imagePaint.color = _imagePaint.color.withOpacity(tipAnimation.value);

      preDrawImage(canvas, size, Offset(targetRect.left, targetRect.top), targetRect.width / imageRect.width);

      canvas.drawImageRect(image, imageRect, targetRect, _imagePaint);
    }

    canvas.drawPath(model.path, _erasePaint);

    canvas.restore();
  }

  void preDrawImage(Canvas canvas, Size size, Offset offset, double scale);

  @override
  bool shouldRepaint(covariant BaseEraseImagePainter oldDelegate) {
    return oldDelegate.model.path != model.path || oldDelegate.gameContainerRect != gameContainerRect;
  }
}