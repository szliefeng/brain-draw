import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/pages/home_ball_page/child/ball_center_container.dart';
import 'package:bestBrain/pages/home_ball_page/child/ball_play.dart';
import 'package:bestBrain/pages/home_ball_page/child/home_ball_bg.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'child/home_ball_top.dart';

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
      body: HomeBallBg(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              SizedBox(height: 6),
              HomeBallTop(),
              Expanded(
                flex: 3,
                child: Center(
                  child: BallCenterContainer(),
                ),
              ),
              Expanded(
                child: BallPlay(),
              ),
              SizedBox(height: Device.get().isTablet ? 100 : 50),
            ],
          ),
        ),
      ),
    );
  }
}
