import 'dart:async';

import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:bestBrain/utils/supercharged_compat.dart';

class GameLikeModel with ChangeNotifier {
  ///是否显示点赞控件
  bool _isVisible = false;

  bool get isVisible => _isVisible;

  ///是否点击
  bool _isClick = false;

  bool get isClick => _isClick;

  bool _goodTip = false;

  bool get goodTip => _goodTip;

  bool _badTip = false;

  bool get badTip => _badTip;

late   Timer? _timer;

  Future<void> hasLike(String umTag) async {
    _isClick = false;
    _goodTip = false;
    _badTip = false;

    if (await AdjustHelper.onlyOnceSp('like_$umTag')) {
      _isVisible = false;
    } else {
      _isVisible = true;
    }
    notifyListeners();
  }

  void onLike(String umTag, bool isLike, BuildContext context) {
    if (_isClick) return;

    AdjustHelper.setOnlyOnceSp('like_$umTag');
    umengEvent(name: 'click_like_level', map: {'level': '$umTag', 'isLike': '$isLike'});
    Provider.of<PlayerModel>(context, listen: false).logic.addCoin(1, method: '点赞');
    _showCoinTip();
  }

  void onLikeInvisible() async {
    _isVisible = false;
    _isClick = false;
    notifyListeners();
  }

  ///显示金币提示
  void _showCoinTip() {
    _isClick = true;
    notifyListeners();
  }

  ///显示冒泡提示
  void showGoodTip() {
    _timer = Timer(500.milliseconds, () {
      _goodTip = true;
      notifyListeners();
      Future.delayed(Duration(milliseconds: 750), () {
        showBadTip();
      });
    });
  }

  void showBadTip() {
    _badTip = true;
    notifyListeners();
    hideGoodAndBadTip();
  }

  void hideGoodAndBadTip() {
    _timer?.cancel();
    _timer = null;
    _timer = Timer(3.seconds, () {
      _goodTip = false;
      _badTip = false;
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
