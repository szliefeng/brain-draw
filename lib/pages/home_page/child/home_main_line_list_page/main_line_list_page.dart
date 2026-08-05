import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../home_top.dart';
import '../home_white_bottom_bg.dart';
import 'child/home_level_list.dart';
import 'child/main_line_list_bg.dart';

class HomeMainLineListPage extends StatelessWidget {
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
                // MainLineListTop(),
                HomeTop(),
                SizedBox(height: 10.w),
                Expanded(
                  child: LevelListWidget(),
                ),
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
