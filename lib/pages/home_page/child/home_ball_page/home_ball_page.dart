import 'package:bestBrain/model/provider/home_ball_model.dart';
import 'package:bestBrain/pages/home_page/child/home_white_bottom_bg.dart';
import 'package:bestBrain/utils/convert_tablet_size.dart';
import 'package:flutter/material.dart';
import 'package:flutter_device_type/flutter_device_type.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';

import 'child/ball_center_container.dart';
import 'child/ball_play.dart';
import 'child/home_ball_bg.dart';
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

    return HomeBallBg(
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          SafeArea(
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
                SizedBox(height: convertWidth(context, 46)),
                SizedBox(height: Device.get().isTablet ? 100 : 50),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: HomeWhiteBottomBg(),
          ),
        ],
      ),
    );
  }
}
