import 'package:bestBrain/model/provider/home_detective_model.dart';
import 'package:bestBrain/widgets/detective_task_card.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:route_observer_mixin/route_observer_mixin.dart';
import 'package:tuple/tuple.dart';

import 'child/home_detective_bg.dart';
import 'child/home_detective_content.dart';
import 'child/home_detective_go.dart';

class HomeDetectivePage extends StatefulWidget {
  @override
  _HomeDetectivePageState createState() => _HomeDetectivePageState();
}

class _HomeDetectivePageState extends State<HomeDetectivePage> with RouteAware, RouteObserverMixin {
  @override
  void didPopNext() {
    //从下一个路由回来
    Provider.of<HomeDetectiveModel>(context, listen: false).logic.checkChange();
  }

  @override
  Widget build(BuildContext context) {
    Provider.of<HomeDetectiveModel>(context, listen: false).setContext(context);

    return Scaffold(
      resizeToAvoidBottomPadding: false,
      body: HomeDetectiveBg(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              Expanded(
                child: Stack(
                  fit: StackFit.expand,
                  children: <Widget>[
                    Align(
                      alignment: Alignment(0, -0.3),
                      child: HomeDetectiveContent(),
                    ),
                    Align(
                      alignment: Alignment(0, 0.8),
                      child: HomeDetectiveGo(),
                    ),
                  ],
                ),
              ),
              TmpAdMobBanner(),
            ],
          ),
        ),
      ),
    );
  }
}
