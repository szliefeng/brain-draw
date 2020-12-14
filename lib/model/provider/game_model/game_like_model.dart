import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/adjust_helper.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameLikeModel with ChangeNotifier {
  ///是否显示点赞控件
  bool _isVisible = false;

  bool get isVisible => _isVisible;

  bool isClick = false;

  Future<void> hasLike(String umTag) async {
    isClick = false;

    if (await AdjustHelper.onlyOnceSp('like_$umTag')) {
      _isVisible = false;
    } else {
      _isVisible = true;
    }
    notifyListeners();
  }

  void onLike(String umTag, bool isLike, BuildContext context) {
    if(isClick) return;

    isClick = true;
    AdjustHelper.setOnlyOnceSp('like_$umTag');
    umengEvent(name: 'click_like_level', map: {'level': '$umTag', 'isLike': '$isLike'});
    Provider.of<PlayerModel>(context, listen: false).logic.addCoin(1);

    notifyListeners();
  }

  void onLikeInvisible() async {
    debugPrint('dismiss');
    _isVisible = false;
    isClick = false;
    notifyListeners();
  }
}
