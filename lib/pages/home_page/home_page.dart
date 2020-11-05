import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/model/sound/bgm_mixin.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_detective_page/home_detective_page.dart';
import 'package:bestBrain/pages/home_page/child/home_pet_page/home_pet_page.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'child/home_ball_page/home_ball_page.dart';
import 'child/home_bottom.dart';
import 'child/home_main_line_list_page/main_line_list_page.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin, WidgetsBindingObserver, BgmMixin {
  AnimationController _controller;
  HomeModel _homeModel;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    _homeModel = Provider.of<HomeModel>(context, listen: false)..setPetEditController(_controller);
  }

  @override
  void dispose() {
    _controller?.dispose();
    _homeModel.setPetEditController(null);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<AdMobModel>(context, listen: false).setContext(context);
    Provider.of<PayModel>(context, listen: false).setContext(context);
    Provider.of<HomeModel>(context, listen: false).setContext(context);
    Provider.of<PetModel>(context, listen: false).setContext(context);
    Provider.of<SettingsToolModel>(context, listen: false).setContext(context);

    return WillPopScope(
      child: DoubleBackToCloseApp(
        child: Scaffold(
          resizeToAvoidBottomPadding: false,
          backgroundColor: Colors.white,
          body: Stack(
            alignment: Alignment.center,
            fit: StackFit.expand,
            children: <Widget>[
              IndexedStack(
                index: 0,
                children: <Widget>[
                  HomePetPage(),
                  HomeMainLineListPage(),
                  HomeBallPage(),
                  HomeDetectivePage(),
                ],
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: HomeBottom(),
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
            ],
          ),
        ),
      ),
      onWillPop: Provider.of<HomeModel>(context, listen: false).logic.onWillPop,
    );
  }
}
