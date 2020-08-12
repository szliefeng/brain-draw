import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/provider/game_model/game_config.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';

class GameTopBarWidget extends StatelessWidget {
  final String isBackHome;

  GameTopBarWidget(this.isBackHome);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 64,
        child: Stack(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: ClickScaleWidget(
                onTap: () async {
                  Provider.of<GameModel>(context, listen: false).onTopBack(context, isBackHome);
                },
                scale: 0.9,
                width: 56,
                height: 56,
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Image.asset(R.assetsImagesGameBack),
                ),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Selector<GameModel, Tuple2<int,GameMode>>(
                selector: (context, model) => Tuple2(model.customsPass,model.gameMode),
                builder: (context, tuple2, child) => Text(
                  tuple2.item2 == GameMode.normal ? S.of(context).game_level(tuple2.item1 + 1) : "故事模式",
                  style: TextStyle(
                      fontSize: 28,
                      color: Color(0xff2b2b2b),
                      fontWeight: getFontWeight(context),
                      fontFamily: getFamilyName(context)),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: StoreNumWidget(isClick: true),
            ),
          ],
        ),
      ),
    );
  }
}

class StoreNumWidget extends StatelessWidget {
  final bool isClick;

  StoreNumWidget({this.isClick = false});

  @override
  Widget build(BuildContext context) {
    return Selector<GlobalModel, int>(
        selector: (context, model) => model.tipCount,
        builder: (context, count, child) => GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                if (isClick) {
                  umengEvent(name: "game_click_store");
                  MusicPlayUtil.playButtonMusic(context);
                  if (Provider.of<GameModel>(context, listen: false).isShowTutorial) {
                    return;
                  }
                  Provider.of<GlobalModel>(context, listen: false).isGameToStore = true;
                  PageConfig.instance.startStorePage(context);
                }
              },
              child: Padding(
                padding: EdgeInsets.all(14),
                child: Container(
                  width: 72,
                  height: 36,
                  child: Stack(
                    children: [
                      Positioned(
                        right: 0,
                        top: 5,
                        child: Container(
                          width: 56,
                          height: 26,
                          alignment: Alignment(0.2, 0.0),
                          decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.black, width: 1),
                              borderRadius:
                                  BorderRadius.only(topRight: Radius.circular(24), bottomRight: Radius.circular(24))),
                          child: Text(
                            "$count",
                            textAlign: TextAlign.center,
                            softWrap: true,
                            style: TextStyle(fontSize: 18, color: Colors.black, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Image.asset(R.assetsImagesStoreLightBulb, width: 36, height: 36),
                    ],
                  ),
                ),
              ),
            ));
  }
}
