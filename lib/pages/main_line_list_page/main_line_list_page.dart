import 'package:bestBrain/model/provider/main_line_list_model.dart';
import 'package:bestBrain/pages/main_line_list_page/child/main_line_list_bg.dart';
import 'package:bestBrain/widgets/tmp_admob_banner.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'child/home_brain_draw_pageview.dart';
import 'child/main_line_list_top.dart';

class MainLineListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<MainLineListModel>(context, listen: false).setContext(context);

    return Scaffold(
      resizeToAvoidBottomPadding: false,
      body: MainLineListBg(
        child: SafeArea(
          child: Column(
            children: <Widget>[
              SizedBox(height: 6),
              MainLineListTop(),
              SizedBox(height: 10),
              Expanded(
                child: HomeBrainDrawPageView(),
              ),
              TmpAdMobBanner(),
            ],
          ),
        ),
      ),
    );
  }
}
