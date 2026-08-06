import 'package:bestBrain/dialog/show_brush_lock_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/brush_bean.dart';
import 'package:bestBrain/model/db/provider/brush_db_provider.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';

class BrushListModel extends ChangeNotifier {
late   CarouselSliderController _controller;

  CarouselSliderController get controller => _controller;

  List<BrushBean> _list = [];

late   BrushDbProvider _brushDbProvider;

  int _currentIndex = 0;

  BrushListModel() {
    _controller = CarouselSliderController();
    _brushDbProvider = BrushDbProvider();
    _list.addAll(brushList);
  }

  ///在数据库中拿到数据重新生成List
  void regenerateBrushList() async {
    //添加默认的笔刷
    await _brushDbProvider.addBrush("brush_1", 0);
    var queryBrushList = await _brushDbProvider.queryBrushList();

    for (var bean in _list) {
      if (bean is VideoBrushBean) {
        BrushDbProvider? firstWhere;
        for (final element in queryBrushList!) {
          if (element.brushName == bean.brushName) {
            firstWhere = element;
            break;
          }
        }
        if (firstWhere != null) {
          bean.videoCount = firstWhere.videoCount;
        }
      }
    }
    await jumpSelectPosition();
    notifyListeners();
  }

  //跳转到当前选择的位置
  Future jumpSelectPosition() async {
    var brushName = await getEquipmentBrushName();
    _currentIndex = _list.indexWhere((element) => element.brushName == brushName);
    if (_currentIndex == -1) {
      _currentIndex = 0;
    }
    _controller.jumpToPage(_currentIndex);
  }

  ///拿到当前笔刷状态
  Future<BrushStatus> getBrushStatus() async {
    var brushBean = _list[_currentIndex];
    return _getBrushStatus(brushBean);
  }

  Future<BrushStatus> _getBrushStatus(BrushBean brushBean) async {
    if (brushBean is VideoBrushBean) {
      //等于0来判断是否已解锁
      if (brushBean.videoCount == 0) {
        if (brushBean.brushName == await getEquipmentBrushName()) {
          return BrushStatus.equipment;
        } else {
          return BrushStatus.unLock;
        }
      } else {
        return BrushStatus.lock;
      }
    }

    return BrushStatus.lock;
  }

  Future<String> getEquipmentBrushName() async {
    var spUtil = await SpUtil.instance;
    var brushName = spUtil.getString(SharedPreferencesKeys.brushName) ?? "brush_1";
    return brushName;
  }

  Future<void> setEquipmentBrushName(String brushName) async {
    var spUtil = await SpUtil.instance;
    spUtil.putString(SharedPreferencesKeys.brushName, brushName);
  }

  ///获取当前笔刷还有多少个广告
  int getCurrentVideoCount() {
    var brushBean = _list[_currentIndex];
    if (brushBean is VideoBrushBean) {
      return brushBean.videoCount;
    }
    return 0;
  }

  void changePageIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  ///点击事件
  Future clickItem(BuildContext context) async {
    FeedbackUtil.click();
    var brushBean = _list[_currentIndex];
    var status = await _getBrushStatus(brushBean);

    //当前已装备了
    if (status == BrushStatus.equipment) {
      return;
    }
    if (status == BrushStatus.unLock) {
      umengEvent(name: "brush_equipment",label:brushBean.brushName);
      await setEquipmentBrushName(brushBean.brushName!);
      notifyListeners();
    } else if (status == BrushStatus.lock && brushBean is VideoBrushBean) {
      int pos = await _queryPreBrushStatus(_currentIndex);

      ///表示上一个已解锁
      if (pos == _currentIndex - 1) {
        //去掉解锁顺序
        var bool = await showRewarded(context, '物品_笔刷解锁', gameMode: brushRewarded);
        if (bool) {
          umengEvent(name: 'unlock_brush', label:brushBean.brushName);
          (_list[_currentIndex] as VideoBrushBean).videoCount--;
          _brushDbProvider.addBrush(brushBean.brushName!, (_list[_currentIndex] as VideoBrushBean).videoCount);
          notifyListeners();
        }
      } else {
        ///前一个未解锁
        showBrushLockPreviousDialog(context, brushImage: _list[pos + 1].brushPic);
      }
    }
  }

  ///递归查找当前位置最近的一个已解锁笔刷
  Future<int> _queryPreBrushStatus(int index) async {
    ///默认是有一个解锁的，此时点击第2个肯定可以解锁
    if (index <= 0) {
      return 0;
    }
    var brushStatus = await _getBrushStatus(_list[index - 1]);
    if (brushStatus != BrushStatus.lock) {
      return index - 1;
    } else {
      return await _queryPreBrushStatus(index - 1);
    }
  }

}
