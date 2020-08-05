import 'package:bestBrain/dialog/reward_success_dialog.dart';
import 'package:bestBrain/model/bean/sign_in_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

const int oneDay = 24 * 60 * 60;

class SignInModel extends ChangeNotifier {
  ///当前签到在哪一天,默认第一天可以签到
  int _curSignInIndex = 0;

  int get curSignInIndex => _curSignInIndex;

  String get nowTime => "${(DateTime.now().millisecondsSinceEpoch / 1000).floor()}";

  final List<SignInBean> signList = [
    SignInBean(awardNum: 1),
    SignInBean(),
    SignInBean(),
    SignInBean(),
    SignInBean(),
    SignInBean(),
    SignInBean(awardNum: 3),
  ];

  void initSignInList() async {
    var spUtil = await SpUtil.instance;
    _curSignInIndex = spUtil.getInt(SharedPreferencesKeys.signInDay) ?? 0;
    debugPrint("_curSignInIndex --> ${_curSignInIndex}");
    for (int i = 0; i < signList.length; i++) {
      if (i < _curSignInIndex) {
        signList[i].state = SignInState.signIn;
      } else if (i > _curSignInIndex) {
        signList[i].state = SignInState.ban;
      } else {
        var bool = await _validTimeInterval();
        debugPrint("bool --> ${bool}");
        if (bool) {
          signList[i].state = SignInState.stay;
        } else {
          signList[i].state = SignInState.ban;
        }
      }
    }
    if (_curSignInIndex == 0) {
      signList[0].state = SignInState.stay;
    }
    notifyListeners();
  }

  Future<bool> _validTimeInterval() async {
    var spUtil = await SpUtil.instance;
    var signTime = spUtil.getString(SharedPreferencesKeys.signInTime) ?? nowTime;
    var difference = int.parse(nowTime) - int.parse(signTime);
    if (difference >= oneDay) {
      return true;
    } else {
      return false;
    }
  }

  ///签到
  void signIn(int index, BuildContext context) async {
    var spUtil = await SpUtil.instance;
    if (signList[index].state == SignInState.stay) {
      MusicPlayUtil.playButtonMusic(context);

      ///此时可以点击
      signList[index].state = SignInState.signIn;
      spUtil.putInt(SharedPreferencesKeys.signInDay, index + 1);
      spUtil.putString(SharedPreferencesKeys.signInTime, nowTime);
      notifyListeners();

      Provider.of<GlobalModel>(context, listen: false).logic.increaseTipCount(signList[index].awardNum);
      showRewardSuccessDialog(context, award: signList[index].awardNum);
    }
  }
}
