import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/pages/home_ball_page/child/ball_center_container.dart';
import 'package:bestBrain/pages/home_ball_page/child/ball_play.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

class HomeBallPage extends StatefulWidget {
  @override
  _HomeBallPageState createState() => _HomeBallPageState();
}

class _HomeBallPageState extends State<HomeBallPage> with RouteAware, RouteObserverMixin {
  @override
  void didPopNext() {
    Provider.of<HomeBallModel>(context, listen: false).logic.updatePage();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<HomeBallModel>(context, listen: false).setContext(context);

    return Scaffold(
      resizeToAvoidBottomPadding: false,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: Stack(
                children: <Widget>[
                  Align(
                    alignment: Alignment(0, -0.3),
                    child: BallCenterContainer(),
                  ),
                  Align(
                    alignment: Alignment(0, 0.8),
                    child: BallPlay(),
                  ),
                ],
              ),
            ),
            TmpAdMobBanner(),
          ],
        ),
      ),
    );
  }
}
