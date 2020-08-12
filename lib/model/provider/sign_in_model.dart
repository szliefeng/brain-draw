import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/reward_success_dialog.dart';
import 'package:bestBrain/model/bean/sign_in_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/utils/game_helper.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/time_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SignInModel extends ChangeNotifier {
  ///当前签到在哪一天,默认第一天可以签到
  int _curSignInIndex = 0;

  int get curSignInIndex => _curSignInIndex;

  String isBackHome;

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
        var bool = await checkToday();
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

  ///签到
  void signIn(int index, BuildContext context) async {
    var spUtil = await SpUtil.instance;
    if (signList[index].state == SignInState.stay) {
      MusicPlayUtil.playButtonMusic(context);
      umengEvent(name: "sign_in_day",label: "${index + 1}");

      ///此时可以点击
      signList[index].state = SignInState.signIn;
      spUtil.putInt(SharedPreferencesKeys.signInDay, index + 1);
      spUtil.putInt(SharedPreferencesKeys.signInTime, nowTime);
      notifyListeners();

      GameHelper.showAddLight(context, () {
        if(isBackHome == "true"){
          PageConfig.instance.startHomePage(context);
        }else{
          Navigator.of(context).pop();
        }
      }, count: signList[index].awardNum);
    }
  }
}
