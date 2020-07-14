import 'package:bestBrain/config/page_config.dart';
import 'package:bestBrain/generated/l10n.dart';
import 'package:bestBrain/model/ad/ad_proxy.dart';
import 'package:bestBrain/model/provider/game_model/game_model.dart';
import 'package:bestBrain/model/provider/global_model.dart';
import 'package:bestBrain/model/umeng/umeng_util.dart';
import 'package:bestBrain/r.dart';
import 'package:bestBrain/utils/music_play_util.dart';
import 'package:bestBrain/utils/translation_helper.dart';
import 'package:bestBrain/widgets/click_scale_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class GameTopBarWidget extends StatelessWidget {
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
                  umengEvent(name: "game_back");
                  MusicPlayUtil.playButtonMusic(context);
                  Provider.of<GlobalModel>(context, listen: false).tipChangeStr = "";
                  await showInterstitialFuture(context);
                  Provider.of<GameModel>(context, listen: false).failLevelDotEvent();
                  PageConfig.instance.startHomePage(context);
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
              child: Selector<GameModel, int>(
                selector: (context, model) => model.customsPass,
                builder: (context, pass, child) => Text(
                  S.of(context).game_level(pass + 1),
                  style: TextStyle(
                      fontSize: 30,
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
                            softWrap: true,
                            style: TextStyle(
                                fontSize: 18, fontWeight: getFontWeight(context), fontFamily: getFamilyName(context)),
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
