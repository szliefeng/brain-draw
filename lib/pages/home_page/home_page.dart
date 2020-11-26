import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/dialog/open_scroll_dialog/open_scroll_dialog.dart';
import 'package:bestBrain/model/provider/ad_model.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/home_scene_model.dart';
import 'package:bestBrain/model/provider/lock_mode_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/pet_rewarded_level_model.dart';
import 'package:bestBrain/model/provider/pet_upgrade_no_coin_model.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/model/sound/bgm_mixin.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'child/home_bottom_tab.dart';
import 'child/home_index_stack.dart';

import 'child/tab_tip.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin, WidgetsBindingObserver, BgmMixin, RouteAware, RouteObserverMixin {
  AnimationController _controller;
  HomeModel _homeModel;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    _homeModel = Provider.of<HomeModel>(context, listen: false)..setPetEditController(_controller);
    Provider.of<PetRewardedLevelModel>(context, listen: false).initData();
    Provider.of<PetUpgradeNoCoinModel>(context, listen: false).initData();
  }

  @override
  void dispose() {
    _controller?.dispose();
    _homeModel.setPetEditController(null);
    super.dispose();
  }

  @override
  void didPopNext() {
    super.didPopNext();
    Provider.of<HomeModel>(context, listen: false).logic.showStoryTutorial();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).setContext(context);
    Provider.of<AdMobModel>(context, listen: false).setContext(context);
    Provider.of<AdModel>(context, listen: false).setContext(context);
    Provider.of<HomeModel>(context, listen: false).setContext(context);
    Provider.of<PetModel>(context, listen: false).setContext(context);
    Provider.of<SettingsToolModel>(context, listen: false).setContext(context);
    Provider.of<LockModeModel>(context, listen: false).setContext(context);
    Provider.of<HomeSceneModel>(context, listen: false).setContext(context);

    return WillPopScope(
      child: DoubleBackToCloseApp(
        child: Scaffold(
          resizeToAvoidBottomPadding: false,
          backgroundColor: Colors.white,
          body: Stack(
            fit: StackFit.expand,
            children: <Widget>[
              HomeIndexStack(),

              Align(
                alignment: Alignment.bottomCenter,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    TabTip(),
                    HomeBottomTab(),
                  ],
                ),
              ),

              /// test
              if (!isRelease)
                Align(
                  alignment: Alignment.centerLeft,
                  child: RaisedButton(
                    onPressed: () => PageConfig.instance.startTestPage(context),
                    child: Text("Test"),
                  ),
                ),
              if (!isRelease)
                Align(
                  alignment: Alignment.centerRight,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      RaisedButton(
                        onPressed: () => Provider.of<HomeModel>(context, listen: false).logic.showHomeTutorial(test: true),
                        child: Text("tutorial"),
                      ),
                      RaisedButton(
                        onPressed: () => Provider.of<HomeModel>(context, listen: false).logic.showStoryTutorial(test: true),
                        child: Text("story tutorial"),
                      ),
                      RaisedButton(
                        onPressed: () => showOpenScrollDialog(context, onNext: () => Provider.of<HomeModel>(context, listen: false).logic.showStoryTutorial(test: true)),
                        child: Text("showOpenScrollDialog"),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
      onWillPop: Provider.of<HomeModel>(context, listen: false).logic.onWillPop,
    );
  }
}
