import 'package:bestBrain/model/bean/game_profile_bean.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';

typedef StoryProgressOnEnd = void Function(double width);

class GameStoryProgress extends StatelessWidget {
  const GameStoryProgress({this.schedule, this.gameStoryBean, this.onSchedule, this.isAnimation = true});

  final int schedule;

  final GameStoryBean gameStoryBean;

  final StoryProgressOnEnd onSchedule;

  final bool isAnimation;

  @override
  Widget build(BuildContext context) {
    debugPrint('schedule --> ${schedule}');
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth - 6.w;
        final value = (width / gameStoryBean.profileList.length) * schedule;
        final imageLeft = value - 18.w < 0 ? 0.0 : value - 18.w;
        onSchedule?.call(imageLeft);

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
                  duration: Duration(milliseconds: isAnimation ? 1500 : 0),
                  decoration: BoxDecoration(
                    color: Color(0xffFFCB20),
                    borderRadius: BorderRadius.all(Radius.circular(12.w)),
                    border: Border.all(),
                  ),
                ),
              ),
              AnimatedPositioned(
                left: imageLeft,
                top: 6.w,
                duration: Duration(milliseconds: isAnimation ? 1500 : 0),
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
