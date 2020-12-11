import 'package:bestBrain/pages/home_page/child/home_main_line_list_page/child/home_story_list.dart';
import 'package:bestBrain/pages/home_page/child/home_main_line_list_page/child/main_line_list_bg.dart';
import 'package:bestBrain/pages/home_page/child/home_main_line_list_page/child/main_line_list_top.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

import '../home_white_bottom_bg.dart';
import 'package:bestBrain/utils/tablet_size_extension.dart';

class HomeStoryPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MainLineListBg(
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          SafeArea(
            child: Column(
              children: <Widget>[
                SizedBox(height: 6.w),
                MainLineListTop(),
                SizedBox(height: 10.tws_1_5),
                // Expanded(
                //   child: HomeBrainDrawPageView(),
                // ),
                Expanded(child: HomeStoryList()),
                SizedBox(height: 46.tws_1_5),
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
