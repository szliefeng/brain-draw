import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/provider/pet_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/child/home_bottom_pet.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'child/home_bottom.dart';
import 'child/home_bottom_pet_edit.dart';
import 'child/home_top.dart';

class HomePage extends StatefulWidget {
  final int initPage;

  HomePage({this.initPage});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with RouteAware, RouteObserverMixin {
  @override
  void didPopNext() {
    //从下一个路由回来
    Provider.of<AdMobModel>(context, listen: false)..setContext(context);
  }

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<HomeModel>(context, listen: false).setContext(context);
    Provider.of<PayModel>(context, listen: false).bindContext(context);
    Provider.of<AdMobModel>(context, listen: false).setContext(context);
    Provider.of<PetModel>(context, listen: false).setContext(context);

    return DoubleBackToCloseApp(
      child: Scaffold(
        resizeToAvoidBottomPadding: false,
        backgroundColor: Colors.white,
        body: Stack(
          alignment: Alignment.center,
          fit: StackFit.expand,
          children: <Widget>[
            Align(
              alignment: Alignment.topCenter,
              child: HomeTop(),
            ),
            Align(
              alignment: Alignment(0, 0.8),
              child: HomeBottom(),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: HomeBottomPet(),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: HomeBottomPetEdit(),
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
    );
  }
}
