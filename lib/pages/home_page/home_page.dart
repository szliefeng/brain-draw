import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/provider/settings_tool_model.dart';
import 'package:bestBrain/model/sound/bgm_mixin.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_bg.dart';
import 'package:bestBrain/pages/home_page/child/home_pet.dart';
import 'package:bestBrain/pages/home_page/child/pet_edit_back.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:bestBrain/widgets/pet_wdiget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'child/home_bottom.dart';
import 'child/home_bottom_pet.dart';
import 'child/home_top.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with SingleTickerProviderStateMixin, WidgetsBindingObserver, BgmMixin {
  AnimationController _controller;

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 250));

    Provider.of<HomeModel>(context, listen: false).setPetEditController(_controller);
  }

  @override
  void dispose() {
    _controller?.dispose();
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
              Align(
                alignment: Alignment.bottomCenter,
                child: HomeBg(),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: HomePet(),
              ),

              InkWell(
                splashColor: Colors.transparent,
                highlightColor: Colors.transparent,
                onTap: () => Provider.of<HomeModel>(context, listen: false).logic.onEnterPet(),
              ),

              Align(
                alignment: Alignment.topCenter,
                child: HomeTop(),
              ),
              Align(
                alignment: Alignment.topLeft,
                child: PetEditBack(),
              ),

              Align(
                alignment: Alignment.bottomCenter,
                child: HomeBottom(),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: HomeBottomPet(),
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
                  child: RaisedButton(
                    onPressed: () => PageConfig.instance.startTestBallsPage(context),
                    child: Text("Test Balls"),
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
