import 'package:bestBrain/config/screen_config.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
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
      child: Container(
        color: Colors.red,
        width: 130.w,
        height: 30.w,
        margin: EdgeInsets.only(bottom: 120.w + bottomAdHeight),
      ),
      selector: (_, model) =>
          model.customsPass < 5 &&
          model.gameMode == normalMode &&
          model.gameStatus != GameStatus.correct &&
          model.hintCount == 3,
    );
  }
}
