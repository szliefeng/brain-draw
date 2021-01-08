import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/r.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'child/game_next_level_bottom.dart';
import 'child/game_tool_bottom.dart';
import 'package:flutter_screenutil/size_extension.dart';
import 'package:supercharged/supercharged.dart';

class GameBottomOperateWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, Tuple2>(
      selector: (context, model) => Tuple2(model.baseGame.isCorrect, model.isEraseMode),
      builder: (context, tuple, child) => tuple.item1
          ? GameNextLevelBottom(Provider.of<GameModel>(context, listen: false).baseGame.isNewLevel)
          : tuple.item2 == true
              ? EraseBottomTip()
              : GameToolBottom(),
    );
  }
}

class EraseBottomTip extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector<GameModel, bool>(
      builder: (_, isShowTip, child) => IgnorePointer(
        ignoring: isShowTip,
        child: AnimatedOpacity(opacity: isShowTip ? 0.0 : 1.0, duration: 250.milliseconds, child: child),
      ),
      child: Container(
        height: 74.w,
        alignment: Alignment.center,
        child: InkWell(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          onTap: () {
            Provider.of<GameModel>(context, listen: false).usingTips();
          },
          child: Container(
            width: 136.w,
            height: 74.w,
            alignment: Alignment.center,
            decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesEraseTipBg))),
            child: Image.asset(R.assetsImagesStoreLightBulb, width: 45.w, height: 46.w),
          ),
        ),
      ),
      selector: (_, model) => model.eraseDrawImpl()?.isShowTip ?? false,
    );
  }
}
