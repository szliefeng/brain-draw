import 'package:bestBrain/model/provider/home_main_line_list_model.dart';
import 'package:bestBrain/pages/home_page/child/home_main_line_list_page/child/home_level_list.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home_white_bottom_bg.dart';
import 'child/home_brain_draw_pageview.dart';
import 'child/main_line_list_bg.dart';
import 'child/main_line_list_top.dart';
import 'package:flutter_screenutil/size_extension.dart';

class HomeMainLineListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    Provider.of<HomeMainLineListModel>(context, listen: false).setContext(context);

    return MainLineListBg(
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          SafeArea(
            child: Column(
              children: <Widget>[
                SizedBox(height: 6.w),
                MainLineListTop(),
                SizedBox(height: 10.w),
                // Expanded(
                //   child: HomeBrainDrawPageView(),
                // ),
                Expanded(child: LevelListWidget()),
                SizedBox(height: 46.w),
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



