import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/logic/erase_item_logic.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/pages/erase_page/erase_identify_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:flutter/material.dart';
import 'dart:ui';
import 'dart:ui' as ui;

import 'package:provider/provider.dart';

class EraseItemModel with ChangeNotifier {
  BuildContext? context;

late   EraseItemLogic logic;

late   EraseIdentifyModel eraseIdentifyModel;

late   ErasePainterModel erasePainterModel;

late   GameModel gameModel;

  Path path = Path();

late   ui.Image image;

  /// 只有是正确擦的图层 才挂上这个提示的动效
  final Animation tipAnimation;
  final EraseItem eraseItem;

  EraseItemModel(this.tipAnimation, this.eraseItem) {
    logic = EraseItemLogic(this);
  }

  void setContext(BuildContext context) async {
    if (this.context == null) {
      this.context = context;
      this.eraseIdentifyModel = Provider.of<EraseIdentifyModel>(context, listen: false);
      this.erasePainterModel = Provider.of<ErasePainterModel>(context, listen: false);
      this.erasePainterModel.addErasePaintListener(logic);
      this.gameModel = Provider.of<GameModel>(context, listen: false);

      if (eraseItem!.isErase == true && !GameHelper.isFlrAnimation(eraseItem.animationEffect!)) {
        await logic.loadImage();
        refresh();
      }
      this.eraseIdentifyModel.bindAnimItemModel(this);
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
