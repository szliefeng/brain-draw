import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';

import 'child/home_brain_draw_pageview.dart';

class MainLineListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomPadding: false,
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Expanded(
              child: HomeBrainDrawPageView(),
            ),
            TmpAdMobBanner(),
          ],
        ),
      ),
    );
  }
}
