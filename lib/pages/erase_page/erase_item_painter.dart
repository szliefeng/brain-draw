import 'dart:ui';
import 'dart:ui' as ui;
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/pages/erase_page/erase_item/erase_image_painter.dart';
import 'package:bestBrain/pages/erase_page/erase_item/erase_image_painter_anim_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sequence_animation/flutter_sequence_animation.dart';
import 'package:provider/provider.dart';

import 'erase_item/base_erase_image_painter.dart';
import 'erase_painter_model.dart';

class EraseItemPaint extends StatelessWidget {
  final ui.Image image;
  final Rect drawRect;

  /// 只有是正确擦的图层 才挂上这个提示的动效
  final Animation tipAnimation;
  final EraseItem eraseItem;

  EraseItemPaint({@required this.image, @required this.drawRect, this.tipAnimation, @required this.eraseItem});

  @override
  Widget build(BuildContext context) {
    Widget child;
    debugPrint('EraseItemPaint:  ${eraseItem.animId}');
    if (eraseItem.animId == null) {
      child = EraseImagePainter();
    } else {
      /// 根据animId 使用不同的程序实现动效
      switch (eraseItem.animId) {
        case 'anim_test':
          child = EraseImagePainterAnimTest();
          break;
        default:
          child = EraseImagePainter();
          break;
      }
    }

    return ChangeNotifierProvider(
      create: (_) => EraseItemModel(image, drawRect, tipAnimation, eraseItem),
      child: child,
    );
  }
}
