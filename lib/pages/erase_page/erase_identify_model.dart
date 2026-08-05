import 'dart:async';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:flutter/material.dart';

class EraseIdentifyModel with ChangeNotifier {
  BuildContext? context;

late   ErasePainterModel paintModel;

late   EraseBean eraseBean;

  bool lock = true;

late   Timer _timer;

  bool _delayTimeDone = false;
  bool _bindItemDone = false;

  List<EraseItemModel>? _animItemModelList;

  Future setContext(BuildContext context, ErasePainterModel painterModel, EraseBean eraseBean) async {
    if (this.context == null) {
      this.context = context;
      this.paintModel = painterModel;
      this.eraseBean = eraseBean;

      _animItemModelList = [];

      _timer = Timer(Duration.zero, () async {
        _delayTimeDone = true;
        _initItem();
      });
    }
  }

  void bindAnimItemModel(EraseItemModel itemModel) {
    if (!_animItemModelList!.contains(itemModel)) _animItemModelList!.add(itemModel);

    _bindItemDone = _animItemModelList!.length == eraseBean.eraseItemList.where((item) => item!.isErase! && !GameHelper.isFlrAnimation(item.animationEffect!)).length;
    _initItem();
  }

  void _initItem() async {
    if (!_bindItemDone || !_delayTimeDone) return;

    /// 有的item多了 加载时间太久了 先直接解锁吧
    lock = false;
    notifyListeners();

    // var time = DateTime.now();

    await Future.forEach<EraseItemModel>(_animItemModelList!, (item) => item.logic.getPixels());

    // var offsetTime = DateTime.now().difference(time);
    // debugPrint('offsetTime: ${offsetTime.inMilliseconds}');

    /// 所有item都初始化好了 才解锁画板
    // lock = false;
    // notifyListeners();
  }

  ///判断验证
  Future<bool> getIdentifyPixes() async {
    if (_animItemModelList == null || _animItemModelList!.isEmpty) return false;

    int correctCount = 0;
    int correctAllCount = 0;
    int errorCount = 0;
    int errorAllCount = 0;
    for (var item in _animItemModelList!) {
      var tuple2 = await item.logic.getRatio();
      if (tuple2 == null) continue;

      switch (item.eraseItem.eraseType) {
        case EraseType.Correct:
          correctCount += tuple2.item1 as int;
          correctAllCount += tuple2.item2 as int;
          break;
        case EraseType.Error:
          errorCount += tuple2.item1 as int;
          errorAllCount += tuple2.item2 as int;
          break;
        default:
          break;
      }
    }
    var errorThreshold = eraseBean.errorThreshold ?? 0.2;
    var correctThreshold = eraseBean.correctThreshold ?? 0.8;
    debugPrint('correctThreshold: $correctThreshold  errorThreshold: $errorThreshold');

    if (errorAllCount > 0) {
      var errorRatio = errorCount.toDouble() / errorAllCount.toDouble();
      debugPrint('错误区域比例：$errorRatio');

      /// 错误区域 超过0.2 false
      if (errorRatio > errorThreshold) return false;
    }

    if (correctAllCount > 0) {
      var correctRatio = correctCount.toDouble() / correctAllCount.toDouble();
      debugPrint('正确区域比例：$correctRatio');

      /// 正确区域 超过0.8 true
      if (correctRatio > correctThreshold) return true;
    }

    return false;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
