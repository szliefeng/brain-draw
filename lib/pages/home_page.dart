import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/remove_ad_dialog.dart';
import 'package:bestBrain/dialog/setting_dialog.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/sp/shared_preferences.dart';
import 'package:bestBrain/model/sp/shared_preferences_keys.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:bestBrain/widgets/home_ad.dart';
import 'package:bestBrain/widgets/transition_anim.dart';
import 'package:flare_flutter/flare_actor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).bindContext(context);

    return DoubleBackToCloseApp(
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Color(0xffffffff),
        body: Stack(
          children: [
            Positioned.fill(
                child: FlareActor(
              "assets/animations/Spin.flr",
              fit: BoxFit.cover,
              alignment: Alignment.center,
              animation: "Spin",
              antialias: false,
            )),
            Positioned(
              left: 16,
              top: 16,
              child: SafeArea(
                child: ClickScaleWidget(
                    onTap: () async {
                      umengEvent(name: "click_setting");
                      MusicPlayUtil.playButtonMusic(context);
                      await showInterstitialFuture(context);
                      showSettingDialog(context);
                    },
                    scale: 0.9,
                    width: 44,
                    height: 44,
                    child: Image.asset(R.assetsImagesHomeSetting)),
              ),
            ),
            Positioned(
              right: 16,
              top: 16,
              child: SafeArea(
                child: Selector<PayModel, bool>(
                  selector: (context, model) => model.isPayRemoveAd,
                  builder: (context, isPayRemoveAd, child) => Offstage(
                    offstage: isPayRemoveAd,
                    child: Padding(
                      padding: EdgeInsets.only(bottom: 10),
                      child: ClickScaleWidget(
                          onTap: () {
                            umengEvent(name: "click_remove_ad_home");
                            MusicPlayUtil.playButtonMusic(context);
                            showRemoveAdDialog(context);
                          },
                          width: 44,
                          height: 44,
                          scale: 0.9,
                          child: Image.asset(R.assetsImagesHomeRemoveAd)),
                    ),
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment(0.9, 0.1),
              child: HomeAd(),
            ),
            Positioned(
              left: 0,
              right: 0,
              bottom: Device.get().isTablet ? 100.0 + 10 : 50.0 + 10,
              child: SafeArea(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    ClickScaleWidget(
                      width: 59,
                      height: 59,
                      onTap: () {
                        MusicPlayUtil.playButtonMusic(context);
                        PageConfig.instance.startSignInPage(context);
                      },
                      child: Image.asset(R.assetsImagesHomeSigninKey),
                    ),
                    ClickScaleWidget(
                      width: 133,
                      height: 133,
                      onTap: () async {
                        await _startPlay(context);
                      },
                      child: Image.asset(R.assetsImagesHomePlayKey),
                    ),
                    ClickScaleWidget(
                      width: 59,
                      height: 59,
                      onTap: () {
                        umengEvent(name: "home_click_store_page");
                        MusicPlayUtil.playButtonMusic(context);
                        Provider.of<GlobalModel>(context, listen: false).isGameToStore = false;
                        PageConfig.instance.startStorePage(context);
                      },
                      child: Image.asset(R.assetsImagesHomeStoreKey),
                    ),
                  ],
                ),
              ),
            ),
            if (!isRelease)
              Align(
                alignment: Alignment.centerLeft,
                child: RaisedButton(
                  onPressed: () {
                    showTransitionAnim(
                      context,
                      ['在安静的树林里，突然传来求救的声音\n\n公主被龙俘虏\n\n故事才刚刚开始'],
                      () => PageConfig.instance.startTestPage(context),
                    );
                    // PageConfig.instance.startTestPage(context);
                  },
                  child: Text("Test"),
                ),
              )
          ],
        ),
      ),
    );
  }

  Future _startPlay(BuildContext context) async {
    umengEvent(name: "click_play");
    MusicPlayUtil.playButtonMusic(context);
    var sp = await SpUtil.instance;
    int customsPass = sp.getInt(SharedPreferencesKeys.customsPass) ?? 0;
    debugPrint("customsPass --> $customsPass");
    if (customsPass >= gameProfileList.length) {
      ///表示已通关
      PageConfig.instance.startGameCompletePage(context);
    } else {
      PageConfig.instance.startGamePage(context);
    }
  }
}
