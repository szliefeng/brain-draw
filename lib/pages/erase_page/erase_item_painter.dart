import 'dart:ui';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/pages/erase_page/erase_item/erase_image_painter.dart';
import 'package:bestBrain/pages/erase_page/erase_item/erase_image_painter_anim_lock.dart';
import 'package:bestBrain/pages/erase_page/erase_item/erase_image_painter_anim_test.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'erase_item/erase_image_painter_anim_fresh_flowers.dart';
import 'erase_item/erase_image_painter_anim_student_bubble.dart';
import 'erase_item/erase_image_painter_anim_suitcase_zipper.dart';

class EraseItemPaint extends StatelessWidget {
  /// 只有是正确擦的图层 才挂上这个提示的动效
  final Animation? tipAnimation;
  final EraseItem eraseItem;

  EraseItemPaint({this.tipAnimation, required this.eraseItem});

  @override
  Widget build(BuildContext context) {
    Widget child;

    if (eraseItem.animId == null) {
      child = EraseImagePainter();
    } else {
      /// 根据animId 使用不同的程序实现动效
      switch (eraseItem.animId) {
        case 'anim_lock':
          child = EraseImagePainterAnimLock();
          break;
        case 'anim_fresh_flowers':
          child = EraseImagePainterAnimFreshFlowers();
          break;
        case 'anim_student_bubble':
          child = EraseImagePainterAnimStudentBubble();
          break;
        case 'anim_suitcase_zipper':
          child = EraseImagePainterAnimSuitcaseZipper();
          break;
        case 'anim_test':
          child = EraseImagePainterAnimTest();
          break;
        default:
          child = EraseImagePainter();
          break;
      }
    }

    return ChangeNotifierProvider(
      create: (_) => EraseItemModel(tipAnimation!, eraseItem),
      child: child,
    );
  }
}
