import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/game_model/normal_draw_impl.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_screenutil/size_extension.dart';

class GameLightNumWidget extends StatelessWidget {
  final bool isClick;

  GameLightNumWidget({this.isClick = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (isClick) {
          umengEvent(name: "game_click_store");
          FeedbackUtil.click();
          var gameModel = Provider.of<GameModel>(context, listen: false);
          if (gameModel.gameMode == normalMode && (gameModel.baseDrawGame as NormalDrawImpl).isShowTutorial) {
            return;
          }
          Provider.of<GlobalModel>(context, listen: false)
            ..isGameToStore = true
            ..curPlayGameMode = Provider.of<GameModel>(context, listen: false).gameMode;
          PageConfig.instance.startStorePage(context);
        }
      },
      child: Container(
        width: 45.w,
        height: 44.w,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.bottomCenter,
              child: Image.asset(R.assetsImagesGameLightNumPic, width: 34.w, height: 37.w),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                width: 29.w,
                height: 15.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameLightNumBg))),
                child: Selector<PlayerModel, int>(
                  builder: (_, light, child) => Text(
                    "$light",
                    textAlign: TextAlign.center,
                    softWrap: true,
                    style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                  selector: (_, model) => model.light,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
