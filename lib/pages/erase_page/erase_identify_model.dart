import 'dart:async';

import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/game_model/erase_item_model.dart';
import 'package:bestBrain/pages/erase_page/erase_painter_model.dart';
import 'package:bestBrain/pages/game_page/game_helper.dart';
import 'package:flutter/material.dart';

class EraseIdentifyModel with ChangeNotifier {
  BuildContext context;

  ErasePainterModel paintModel;

  EraseBean eraseBean;

  bool lock = true;

  Timer _timer;

  bool _delayTimeDone = false;
  bool _bindItemDone = false;

  List<EraseItemModel> _animItemModelList;

  Future setContext(BuildContext context, ErasePainterModel painterModel, EraseBean eraseBean) async {
    if (this.context == null) {
      this.context = context;
      this.paintModel = painterModel;
      this.eraseBean = eraseBean;

      _animItemModelList = [];

      // 等页面切换动效完成后 再去计算   250 + 50  动效最后好像会卡一帧  多等50ms
      _timer = Timer(const Duration(milliseconds: 300), () async {
        _delayTimeDone = true;
        _initItem();
      });
    }
  }

  void bindAnimItemModel(EraseItemModel itemModel) {
    if (!_animItemModelList.contains(itemModel)) _animItemModelList.add(itemModel);

    _bindItemDone = _animItemModelList.length == eraseBean.eraseItemList.where((item) => item.isErase && !GameHelper.isFlrAnimation(item.animationEffect)).length;
    _initItem();
  }

  void _initItem() async {
    if (!_bindItemDone || !_delayTimeDone) return;

    for (var item in _animItemModelList) {
      await item.logic.init();
    }

    /// 所有item都初始化好了 才解锁画板
    lock = false;
    notifyListeners();
  }

  ///判断验证
  Future<bool> getIdentifyPixes() async {
    if (_animItemModelList == null || _animItemModelList.isEmpty) return false;

    int correctCount = 0;
    int correctAllCount = 0;
    int errorCount = 0;
    int errorAllCount = 0;
    for (var item in _animItemModelList) {
      var tuple2 = await item.logic.getRatio();
      // 有item还没准备好
      if (tuple2 == null) return false;

      if (item.eraseItem.isCorrect) {
        correctCount += tuple2.item1;
        correctAllCount += tuple2.item2;
      } else {
        errorCount += tuple2.item1;
        errorAllCount += tuple2.item2;
      }
    }

    if(errorAllCount > 0){
      var errorRatio = errorCount.toDouble() / errorAllCount.toDouble();
      debugPrint('错误区域比例：$errorRatio');

      /// 错误区域 超过0.2 false
      if (errorRatio > 0.2) return false;
    }

    if(correctAllCount > 0){
      var correctRatio = correctCount.toDouble() / correctAllCount.toDouble();
      debugPrint('正确区域比例：$correctRatio');

      /// 正确区域 超过0.8 true
      if (correctRatio > 0.8) return true;
    }

    return false;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
