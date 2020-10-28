import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/game_model/game_timing_mode_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/provider/player_model.dart';
import 'package:bestBrain/model/provider/remote_config_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/feedback_util.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

import 'game_level_title_widget.dart';

class GameFollowTopBarWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        width: 103,
        height: 48,
        alignment: Alignment.centerRight,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Align(
              alignment: Alignment(0.0, 0.6),
              child: Selector<GlobalModel, bool>(
                selector: (context, model) => model.isShowCartoon,
                builder: (context, isShowCartoon, child) => isShowCartoon ? AreaIcon() : SizedBox.shrink(),
              ),
            ),
            SizedBox(width: 9),
            _RightWidget(),
          ],
        ),
      ),
    );
  }
}

class _RightWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Selector2<GameModel, GlobalModel, Tuple2<bool, bool>>(
      builder: (context, tuple, child) => AnimatedSwitcher(
        duration: Duration(milliseconds: 50),
        child: tuple.item1 ? _CoinNumWidget() : GameTimingTime(tuple.item2 || Provider.of<RemoteConfigModel>(context,listen: false).areaLimit == 0),
      ),
      selector: (context, model, globalModel) => Tuple2(model.isGameStatusCorrect, globalModel.isShowCartoon),
    );
  }
}

class GameTimingTime extends StatelessWidget {

  final bool isShow;

  const GameTimingTime(this.isShow);

  @override
  Widget build(BuildContext context) {
    return Consumer<GameTimingModeModel>(
      builder: (context, model, child) => Visibility(
        visible: model.showTiming && isShow,
        child: Container(
          margin: EdgeInsets.only(left: 7, right: 5),
          width: 42,
          height: 45,
          alignment: Alignment(0.0, 0.2),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(
                  (model.countTimer - 1) == 0 ? R.assetsImagesGameTimingModeEndBg : R.assetsImagesGameTimingModeBg),
            ),
          ),
          child: Text(
            "${model.countTimer - 1}",
            style: TextStyle(fontSize: 15, color: Colors.black, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}

class _CoinNumWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        umengEvent(name: "game_click_coin");
        FeedbackUtil.click();
        if (Provider.of<GameModel>(context, listen: false).normalLevelModel.isShowTutorial) {
          return;
        }
        PageConfig.instance.startStorePage(context);
      },
      child: Container(
        width: 50,
        height: 48,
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
                  builder: (_, coin, child) => Text(
                    "$coin",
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
    );
  }
}
