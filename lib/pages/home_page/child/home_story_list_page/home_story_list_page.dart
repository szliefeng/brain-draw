import 'package:bestBrain/pages/home_page/child/home_story_list_page/child/home_story_list.dart';
import 'package:bestBrain/pages/home_page/child/home_top.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../home_white_bottom_bg.dart';
import 'child/story_list_bg.dart';

class HomeStoryListPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return StoryListBg(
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
                  child: HomeStoryList(),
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
