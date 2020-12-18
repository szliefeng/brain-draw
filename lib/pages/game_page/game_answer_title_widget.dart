import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_draw_answer_model.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:provider/provider.dart';

class GameAnswerTitleWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      builder: (_, isShow, child) => Visibility(
        visible: isShow,
        child: child,
      ),
      selector: (_, model) =>
          model.customsPass < 5 &&
          model.gameMode == normalMode &&
          model.gameStatus != GameStatus.correct &&
          model.hintCount == 3,
      child: Container(
        width: 323.w,
        height: 77.w,
        margin: EdgeInsets.only(bottom: 110.w + bottomAdHeight),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Transform.translate(
                offset: Offset(0.0, -17.w),
                child: _NoviceTips(),
              ),
            ),
            Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameAnswerYellowBg))),
              child: _DrawAnswer(),
            ),
          ],
        ),
      ),
    );
  }
}

class _NoviceTips extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  Container(
      width: 95.w,
      height: 47.w,
      alignment: Alignment(0.0, -0.5),
      decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameAnswerBlackBg))),
      child: Text(
        S.of(context).noviceTips,
        style: TextStyle(
          fontSize: 14.sp,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
    );
  }
}


class _DrawAnswer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameDrawAnswerModel, String>(
      builder: (_, answer, child) =>
          Text(
            '${S.of(context).painting}: $answer',
            style: TextStyle(
                color: Color(0xff28272B),
                fontWeight: FontWeight.bold,
                fontSize: 16.sp
            ),
          ),
      selector: (_, model) => model.translateAnswer,
    );
  }
}

