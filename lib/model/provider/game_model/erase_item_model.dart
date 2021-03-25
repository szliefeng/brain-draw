import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/logic/erase_item_logic.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:ui' as ui;

import 'package:provider/provider.dart';

class EraseItemModel with ChangeNotifier {
  BuildContext context;

  EraseItemLogic logic;

  EraseIdentifyModel eraseIdentifyModel;

  ErasePainterModel erasePainterModel;

  Path path = Path();

  final ui.Image image;
  final Rect drawRect;
  /// 只有是正确擦的图层 才挂上这个提示的动效
  final Animation tipAnimation;
  final EraseItem eraseItem;

  EraseItemModel(this.image, this.drawRect, this.tipAnimation, this.eraseItem) {
    logic = EraseItemLogic(this);
  }

  void setContext(BuildContext context) {
    if (this.context == null) {
      this.context = context;
      this.eraseIdentifyModel = Provider.of<EraseIdentifyModel>(context, listen: false);
      this.eraseIdentifyModel.bindAnimItemModel(this);
      this.erasePainterModel = Provider.of<ErasePainterModel>(context, listen: false);
      this.erasePainterModel.addErasePaintListener(logic);
    }
  }

  void refresh() {
    notifyListeners();
  }

  @override
  void dispose() {
    this.erasePainterModel?.removeErasePaintListener(logic);
    logic.dispose();
    super.dispose();
  }
}
