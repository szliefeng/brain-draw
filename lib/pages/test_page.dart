import 'package:bestBrain/config/notification_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/egg_broken_dialog/egg_broken_dialog.dart';
import 'package:bestBrain/dialog/game_setting_dialog.dart';
import 'package:bestBrain/dialog/light_convert_coin_dialog.dart';
import 'package:bestBrain/dialog/reward_light_dialog/reward_light_dialog.dart';
import 'package:bestBrain/dialog/reward_success_dialog/reward_light_coin_dialog.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/logic/admob_logic.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_ad_manager_plugin/model/ad_manager.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';

class TestPage extends StatefulWidget {
  @override
  _TestPageState createState() => _TestPageState();
}

class _TestPageState extends State<TestPage> {
  TextEditingController _lightController;
  TextEditingController _coinController;

  @override
  void initState() {
    super.initState();
    _lightController = TextEditingController.fromValue(
      TextEditingValue(
        text: '${Provider.of<PlayerModel>(context, listen: false).light}',
        selection: TextSelection.fromPosition(
          TextPosition(
            affinity: TextAffinity.downstream,
            offset: '${Provider.of<PlayerModel>(context, listen: false).light}'.length,
          ),
        ),
      ),
    );

    _coinController = TextEditingController.fromValue(
      TextEditingValue(
        text: '${Provider.of<PlayerModel>(context, listen: false).coin}',
        selection: TextSelection.fromPosition(
          TextPosition(
            affinity: TextAffinity.downstream,
            offset: '${Provider.of<PlayerModel>(context, listen: false).coin}'.length,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        physics: BouncingScrollPhysics(),
        slivers: <Widget>[
          SliverSafeArea(
            sliver: SliverToBoxAdapter(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  TextField(
                    controller: _lightController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: '灯泡'),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      var light = int.parse(_lightController.text);
                      Provider.of<PlayerModel>(context, listen: false)
                        ..light = light
                        ..refresh();

                      var spUtil = await SpUtil.instance;
                      spUtil.putInt(SharedPreferencesKeys.tipCount, light);

                      Navigator.pop(context);
                    },
                    child: Text("确定"),
                  ),
                  Text("当前最大关卡为 ${gameNormalList.length}"),
                  RaisedButton(
                    onPressed: () async {
                      Navigator.of(context).pop();
                    },
                    child: Text("退出当前页面"),
                  ),
                  TextField(
                    controller: _coinController,
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: '金币'),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      var coin = int.parse(_coinController.text);
                      Provider.of<PlayerModel>(context, listen: false)
                        ..coin = coin
                        ..refresh();

                      var spUtil = await SpUtil.instance;
                      spUtil.putInt(SharedPreferencesKeys.coin, coin);

                      Navigator.pop(context);
                    },
                    child: Text("确定"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      showGameSettingDialog(context);
                    },
                    child: Text("game Setting dialog"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      showRewardLightDialog(context, isHideBag: true);
                    },
                    child: Text("show Reward Light"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      PageConfig.instance.startGameCompletePage(context, replace: true);
                    },
                    child: Text("game complete"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      PageConfig.instance.startStoryEndPage(context, 0, replace: true);
                    },
                    child: Text("game story end"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      showRewardSuccessDialog(context, coin: 100, type: TYPE_DEFAULT);
                    },
                    child: Text("showRewardSuccessDialog  coin: 100 type_default"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      showRewardSuccessDialog(context, coin: 100, type: TYPE_STORE);
                    },
                    child: Text("showRewardSuccessDialog  coin: 100 type_store"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      showRewardSuccessDialog(context, light: 2, type: TYPE_GAME);
                    },
                    child: Text("showRewardSuccessDialog  light: 2 type_game"),
                  ),
                  Divider(),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showEggSplit1(context),
                    child: Text("showEggSplit1"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showEggSplit2(context),
                    child: Text("showEggSplit2"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showEggSplit3(context),
                    child: Text("showEggSplit3"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showPet(context),
                    child: Text("showPet"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showPetHelp(context, level: 3),
                    child: Text("showPetHelp 3"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showTutorialBall(context),
                    child: Text("showTutorialBall"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showTutorialDetective(context),
                    child: Text("showTutorialDetective"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showTutorialStory(context),
                    child: Text("showTutorialStory"),
                  ),
                  Divider(),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showRemindRescuePrincess(context),
                    child: Text("showRemindRescuePrincess"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showRemindHelpLitterSister(context),
                    child: Text("showRemindHelpLitterSister"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showRemindPersonLife(context),
                    child: Text("showRemindPersonLife"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showRemindEscapeFromTheCastle(context),
                    child: Text("showRemindEscapeFromTheCastle"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showRemindDetective(context),
                    child: Text("showRemindDetective"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showRemindBall(context),
                    child: Text("showRemindBall"),
                  ),
                  Divider(),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockRescuePrincess(context),
                    child: Text("showUnlockRescuePrincess"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockHelpLitterSister(context),
                    child: Text("showUnlockHelpLitterSister"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockPersonLife(context),
                    child: Text("showUnlockPersonLife"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockEscapeFromTheCastle(context),
                    child: Text("showUnlockEscapeFromTheCastle"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockDetective(context),
                    child: Text("showUnlockDetective"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockBall(context),
                    child: Text("showUnlockBall"),
                  ),
                  Divider(),
                  RaisedButton(
                    onPressed: () => PageConfig.instance.startTestBallsPage(context),
                    child: Text("球球关卡"),
                  ),
                  RaisedButton(
                    onPressed: () => PageConfig.instance.startTestDetectivePage(context),
                    child: Text("大侦探关卡"),
                  ),
                  RaisedButton(
                    onPressed: () => showEggBrokenDialog(context),
                    child: Text("showEggBrokenDialog"),
                  ),
                  RaisedButton(
                    onPressed: () => NotificationConfig.instance.showUnlockRescuePrincess(context),
                    child: Text("showUnlockRescuePrincess"),
                  ),
                  Divider(),
                  RaisedButton(
                    onPressed: () async {
                      var adDetailLocal = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
                      if (adDetailLocal != null) {
                        await PageConfig.instance.startInternalAdPage(context, adDetailLocal: adDetailLocal, seconds: 10);
                        showToast('关闭内推，继续');
                      } else {
                        showToast('没有内推');
                      }
                    },
                    child: Text("激励里面的内推 10s"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      var adDetailLocal = await AdManager.instance.showRandomAd(isCheckOffsetTime: false, isCheckCount: false);
                      if (adDetailLocal != null) {
                        await PageConfig.instance.startInternalAdPage(context, adDetailLocal: adDetailLocal);
                        showToast('关闭内推，继续');
                      } else {
                        showToast('没有内推');
                      }
                    },
                    child: Text("插屏里面的内推"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      Provider.of<AdMobModel>(context, listen: false).logic.showInterstitialComposeAd(
                            callback: InterstitialCallback(
                              onNext: () => showToast('组合插屏 true onNext'),
                              onNoAd: () => showToast('组合插屏 false onNoAd'),
                              onRepeat: () => showToast('组合插屏 false onRepeat'),
                              onInvalid: () => showToast('组合插屏 false onInvalid'),
                            ),
                          );
                    },
                    child: Text("组合插屏"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      Provider.of<AdMobModel>(context, listen: false).logic.showRewardedComposeAd(
                            callback: RewardedCallback(
                              onNext: () => showToast('组合激励 true onNext'),
                              onCancel: () => showToast('组合激励 true onCancel'),
                              onNoAd: () => showToast('组合激励 false onNoAd'),
                              onRepeat: () => showToast('组合激励 false onRepeat'),
                              onInvalid: () => showToast('组合激励 false onInvalid'),
                            ),
                          );
                    },
                    child: Text("组合激励"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      Provider.of<AdMobModel>(context, listen: false).logic.showInterstitialAd(
                            callback: InterstitialCallback(
                              onNext: () => showToast('插屏 true onNext'),
                              onNoAd: () => showToast('插屏 false onNoAd'),
                              onRepeat: () => showToast('插屏 false onRepeat'),
                              onInvalid: () => showToast('插屏 false onInvalid'),
                            ),
                          );
                    },
                    child: Text("插屏"),
                  ),
                  RaisedButton(
                    onPressed: () async {
                      Provider.of<AdMobModel>(context, listen: false).logic.showRewardedAd(
                            callback: RewardedCallback(
                              onNext: () => showToast('激励 true onNext'),
                              onCancel: () => showToast('激励 true onCancel'),
                              onNoAd: () => showToast('激励 false onNoAd'),
                              onRepeat: () => showToast('激励 false onRepeat'),
                              onInvalid: () => showToast('激励 false onInvalid'),
                            ),
                          );
                    },
                    child: Text("激励"),
                  ),
                  Divider(),
                  RaisedButton(
                    onPressed: () => showLightConvertCoinDialog(context, 3, 315),
                    child: Text("showLightConvertCoinDialog"),
                  ),
                ],
              ),
            ),
          ),
          SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, index) => InkWell(
                onTap: () async {
                  var spUtil = await SpUtil.instance;
                  spUtil.putInt(SharedPreferencesKeys.customsPass, index);
                  PageConfig.instance.startGamePage(context, selectLevel: index);
                },
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  child: buildText(index),
                ),
              ),
              childCount: gameNormalList.length,
            ),
          ),
          SliverPadding(padding: EdgeInsets.all(50)),
        ],
      ),
    );
  }

  Widget buildText(int index) {
    var str;
    var data = gameNormalList[index];
    if (data is GameProfileBean) {
      str = data.answer.toString();
    } else if (data is GameBallsBean) {
      str = '球球 ${data.levelId}';
    }

    return Text(
      "level ${index + 1}  $str",
      style: TextStyle(fontSize: 20, color: Colors.black, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
    );
  }
}
