import 'package:bestBrain/config/build_config.dart';
import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/admob_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/home_model.dart';
import 'package:bestBrain/model/provider/pay_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/pages/home_page/home_ball_pageview.dart';
import 'package:bestBrain/pages/home_page/home_bottom_bar.dart';
import 'package:bestBrain/pages/home_page/home_brain_draw_pageview.dart';
import 'package:bestBrain/pages/home_page/home_top_bar.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/firebase_message_helper.dart';
import 'package:bestBrain/widgets/double_back_to_close_app.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:tuple/tuple.dart';

import 'home_page/detective/home_detective_pageview.dart';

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
    Provider.of<AdMobModel>(context,listen: false)..setContext(context);
  }

  @override
  void initState() {
    super.initState();
    umengEvent(name: "enter_home_page");

    ///初始化firebase通知
    FirebaseMessageHelper.instance;
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<PayModel>(context, listen: false).bindContext(context);
    Provider.of<HomeModel>(context, listen: false).initPage = widget.initPage;
    Provider.of<AdMobModel>(context,listen: false)..setContext(context);

    return DoubleBackToCloseApp(
      child: Scaffold(resizeToAvoidBottomPadding: false, backgroundColor: Color(0xffffffff), body: _HomePage()),
    );
  }
}

class _HomePage extends StatefulWidget {
  @override
  __HomePageState createState() => __HomePageState();
}

class __HomePageState extends State<_HomePage> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(child: Image.asset(R.assetsImagesSignInBg, fit: BoxFit.cover)),
        Column(
          children: [
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _HomeCenterView(),
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Selector2<HomeModel, GlobalModel, Tuple2<int, Locale>>(
                        selector: (context, model, globalModel) => Tuple2(model.currentTab, globalModel.currentLocale), builder: (context, tuple2, child) => HomeBottomBar(tuple2)),
                  ),
                  if (!isRelease)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: RaisedButton(
                        onPressed: () {
                          PageConfig.instance.startTestPage(context);
                        },
                        child: Text("Test"),
                      ),
                    ),
                  if (!isRelease)
                    Align(
                      alignment: Alignment.centerRight,
                      child: RaisedButton(
                        onPressed: () {
                          PageConfig.instance.startTestBallsPage(context);
                        },
                        child: Text("Test Balls"),
                      ),
                    )
                ],
              ),
            ),
            TmpAdMobBanner(),
            Selector<AdMobModel, bool>(
              builder: (_, isBanner, child) => Container(
                height: MediaQuery.of(context).padding.bottom,
                color: isBanner ? Colors.black : Colors.white,
              ),
              selector: (_, model) => model.isBanner,
            ),
          ],
        ),
      ],
    );
  }
}

class _HomeCenterView extends StatefulWidget {
  @override
  __HomeCenterViewState createState() => __HomeCenterViewState();
}

class __HomeCenterViewState extends State<_HomeCenterView> {
  @override
  Widget build(BuildContext context) {
    return Selector<HomeModel, int>(
      builder: (_, currentTab, child) => IndexedStack(
        index: currentTab,
        children: [
          HomeBrainDrawPageView(),
          HomeBallPageView(),
          HomeDetectivePageView(),
        ],
      ),
      selector: (_, model) => model.currentTab,
    );
  }
}
