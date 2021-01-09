import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GameStoryProgress extends StatelessWidget {
  const GameStoryProgress({this.schedule, this.gameStoryBean});

  final int schedule;

  final GameStoryBean gameStoryBean;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - 6.w;
        final value = (width / gameStoryBean.profileList.length) * schedule;
        return Container(
          child: Stack(
            children: [
              Align(
                alignment: Alignment(-1.0, 0.1),
                child: Container(
                  margin: EdgeInsets.only(right: 6.w),
                  height: 13.w,
                  decoration: BoxDecoration(
                    color: Color(0xff9B7700),
                    borderRadius: BorderRadius.all(Radius.circular(12.w)),
                    border: Border.all(),
                  ),
                ),
              ),
              Align(
                alignment: Alignment(-1.0, 0.1),
                child: AnimatedContainer(
                  height: 13.w,
                  width: value,
                  margin: EdgeInsets.only(right: 6.w),
                  duration: Duration(milliseconds: 1500),
                  decoration: BoxDecoration(
                    color: Color(0xffFFCB20),
                    borderRadius: BorderRadius.all(Radius.circular(12.w)),
                    border: Border.all(),
                  ),
                ),
              ),
              AnimatedPositioned(
                left: value - 18.w < 0 ? 0 : value - 18.w,
                top: 6.w,
                duration: Duration(milliseconds: 1500),
                child: Image.asset(
                  gameStoryBean.progressImage,
                  width: 24.w,
                  height: 40.w,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
