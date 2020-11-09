import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameCoinNumWidget extends StatelessWidget {
  final bool isClick;

  GameCoinNumWidget({this.isClick = false});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        if (isClick) {
          umengEvent(name: "game_click_store");
          FeedbackUtil.click();
          Provider.of<GlobalModel>(context, listen: false).isGameToStore = true;
          PageConfig.instance.startStorePage(context);
        }
      },
      child: Padding(
        padding: EdgeInsets.only(right: 14),
        child: Container(
          width: 45,
          height: 44,
          child: Stack(
            children: [
              Align(
                alignment: Alignment.bottomLeft,
                child: Image.asset(R.assetsImagesStoreCoinPic, width: 42, height: 42),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  width: 29,
                  height: 15,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(image: DecorationImage(image: AssetImage(R.assetsImagesGameLightNumBg))),
                  child: Selector<PlayerModel, int>(
                    builder: (_, light, child) => Text(
                      "$light",
                      textAlign: TextAlign.center,
                      softWrap: true,
                      style: TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.black),
                    ),
                    selector: (_, model) => model.coin,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
